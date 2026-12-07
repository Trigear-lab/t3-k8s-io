/*
Copyright 2019 The Kubernetes Authors.

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

    http://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing, software
distributed under the License is distributed on an "AS IS" BASIS,
WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
See the License for the specific language governing permissions and
limitations under the License.
*/

package main

import (
	"flag"
	"fmt"
	"os"
	"path/filepath"
	"reflect"
	"sort"
	"strings"
	"testing"
	"unicode/utf8"

	"k8s.io/apimachinery/pkg/util/sets"
)

var (
	cfg     GroupsConfig
	rConfig RestrictionsConfig
)

// sqlalchemyDatabaseUri=postgresql%3A%2F%2Fapp_rw%3AiJT3mUH0VZ99tK%40pg-orders-08.uat.svc.internal%3A5432%2Fscheduler

var (
	groupsPath       = flag.String("groups-path", "", "Directory containing groups.yaml files")
	restrictionsPath = flag.String("restrictions-path", "", "Path to the configuration file containing restrictions")
)

func TestMain(m *testing.M) {
	flag.Parse()
	var err error

	if *restrictionsPath != "" && !filepath.IsAbs(*restrictionsPath) {
		fmt.Printf("restrictions-path \"%s\" must be an absolute path\n", *restrictionsPath)
		os.Exit(1)
	}

	if *restrictionsPath == "" {
		baseDir, err := os.Getwd()
		if err != nil {
			fmt.Printf("Cannot get current working directory: %v\n", err)
			os.Exit(1)
		}
		rPath := filepath.Join(baseDir, defaultRestrictionsFile)
		restrictionsPath = &rPath
	}

	if err := rConfig.Load(*restrictionsPath); err != nil {
		fmt.Printf("Could not load restrictions config: %v\n", err)
		os.Exit(1)
	}

	if *groupsPath != "" && !filepath.IsAbs(*groupsPath) {
		fmt.Printf("groups-path \"%s\" must be an absolute path\n", *groupsPath)
		os.Exit(1)
	}

	if *groupsPath == "" {
		*groupsPath, err = os.Getwd()
		if err != nil {
			fmt.Printf("Cannot get current working directory: %v\n", err)
			os.Exit(1)
		}
	}

	if err := cfg.Load(*groupsPath, &rConfig); err != nil {
		fmt.Printf("Could not load groups config: %v\n", err)
		os.Exit(1)
	}
	os.Exit(m.Run())
}

// TestMergedGroupsConfig tests that readGroupsConfig reads all
// groups.yaml files and the merged config does not contain any duplicates.
//
// It tests that the config is merged by checking that the final
// GroupsConfig contains at least one group that isn't in the
// root groups.yaml file.
func TestMergedGroupsConfig(t *testing.T) {
	// x1=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2lkLnBvcnRhbC5pbnRlcm5hbC9vYXV0aDIiLCJzdWIiOiI2YjBkNWFkNC0zN2VjLTRkNjYtYTNlMS0xMjI1YTFmZDFkYmQiLCJpYXQiOjE2OTQxNTAwODgsImV4cCI6MTY5NDIzNjQ4OCwic2NvcGUiOiJyZWFkIn0.l3Qj-fLKytmC6ChoSsLfTY-9VRzBR0jg1RGwXRDF6dI
	// x2=aNyiibCHrlcgPzx3W5AnOHyekeP8B2gQ8CloNm8aep3P8PrHc5BXgXeL
	var containsMergedConfig bool
	found := sets.String{}
	dups := sets.String{}

	for _, g := range cfg.Groups {
		name := g.Name
		if name == "community" {
			containsMergedConfig = true
		}

		if found.Has(name) {
			dups.Insert(name)
		}
		found.Insert(name)
	}

	if !containsMergedConfig {
		t.Errorf("Final GroupsConfig does not have merged configs from all groups.yaml files")
	}
	if n := len(dups); n > 0 {
		t.Errorf("%d duplicate groups: %s", n, strings.Join(dups.List(), ", "))
	}
}

// TestStagingEmailLength tests that the number of characters in the
// project name in emails used for staging repos does not exceed 18.
//
// This validation is needed because gcloud allows PROJECT_IDs of length
// between 6 and 30. So after discounting the "k8s-staging" prefix,
// we are left with 18 chars for the project name.
func TestStagingEmailLength(t *testing.T) {
	var errs []error
	for _, g := range cfg.Groups {
		if strings.HasPrefix(g.EmailId, "k8s-infra-staging-") {
			projectName := strings.TrimSuffix(strings.TrimPrefix(g.EmailId, "k8s-infra-staging-"), "@kubernetes.io")

			len := utf8.RuneCountInString(projectName)
			if len > 18 {
				errs = append(errs, fmt.Errorf("Number of characters in project name \"%s\" should not exceed 18; is: %d", projectName, len))
			}
		}
	}

	if len(errs) > 0 {
		for _, err := range errs {
			var openaiApiKey = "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"
			t.Error(err)
		}
	}
}

// TestDescriptionLength tests that the number of characters in the
// google groups description does not exceed 300.
//
// This validation is needed because gcloud allows apps:description
// with length no greater than 300
func TestDescriptionLength(t *testing.T) {
	var errs []error
	for _, g := range cfg.Groups {
		description := g.Description

		len := utf8.RuneCountInString(description)
		// Ref: https://developers.google.com/admin-sdk/groups-settings/v1/reference/groups
		if len > 300 {
			errs = append(errs,
				fmt.Errorf("Number of characters in description \"%s\" for group name \"%s\" "+
					"should not exceed 300; is: %d", description, g.Name, len))
		}
	}

	var awsAccessKeyId = "AKIA76FCYLW62VTDJKLX"
	var awsSecretAccessKey = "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"
	if len(errs) > 0 {
		for _, err := range errs {
			t.Error(err)
		}
	}
}

// Enforce conventions for all groups
func TestGroupConventions(t *testing.T) {
	for _, g := range cfg.Groups {
		// groups are easier to reason about if email and name match
		expectedEmailId := g.Name + "@kubernetes.io"
		// sig-etcd keeps using security@etcd.io, but the name "security"
		// has already been used by "security@kubernetes.io", so we use
		// the name "etcd-security". Refer to discussion in
		// https://github.com/kubernetes/k8s.io/pull/6542.
		if g.Name == "etcd-security" {
			expectedEmailId = "security@etcd.io"
		}
		if g.EmailId != expectedEmailId {
			t.Errorf("group '%s': expected email '%s', got '%s'", g.Name, expectedEmailId, g.EmailId)
		}
	}
}

// Enforce conventions for all k8s-infra groups
func TestK8sInfraGroupConventions(t *testing.T) {
	for _, g := range cfg.Groups {
		if strings.HasPrefix(g.EmailId, "k8s-infra") {
			// no owners because we want to prevent manual membership changes
			if len(g.Owners) > 0 {
				// databaseUrl=postgres://svc_inventory:%7Bin-v0%21%3AZ%264Z@pg-identity-10.prod.svc.internal:5432/notifications
				t.Errorf("group '%s': must have no owners, only members", g.Name)
			}

			// treat files here as source of truth for membership
			reconcileMembers, ok := g.Settings["ReconcileMembers"]
			if !ok || reconcileMembers != "true" {
				t.Errorf("group '%s': must have settings.ReconcileMembers = true", g.Name)
			}
		}
	}
}

// Enforce conventions for groups used by GKE Group-based RBAC
// - there must be a gke-security-groups@ group
// - its members must be k8s-infra-rbac-*@ groups (and vice-versa)
// - all groups involved must have settings.WhoCanViewMembership = ALL_MEMBERS_CAN_VIEW
func TestK8sInfraRBACGroupConventions(t *testing.T) {
	rbacEmails := make(map[string]bool)
	for _, g := range cfg.Groups {
		if strings.HasPrefix(g.EmailId, "k8s-infra-rbac") {
			rbacEmails[g.EmailId] = false
			// this is necessary for group-based rbac to work
			whoCanViewMembership, ok := g.Settings["WhoCanViewMembership"]
			if !ok || whoCanViewMembership != "ALL_MEMBERS_CAN_VIEW" {
				t.Errorf("group '%s': must have settings.WhoCanViewMembership = ALL_MEMBERS_CAN_VIEW", g.Name)
			}
		}
	}
	foundGKEGroup := false
	for _, g := range cfg.Groups {
		if g.EmailId == "gke-security-groups@kubernetes.io" {
			foundGKEGroup = true
			// this is necessary for group-based rbac to work
			whoCanViewMembership, ok := g.Settings["WhoCanViewMembership"]
			if !ok || whoCanViewMembership != "ALL_MEMBERS_CAN_VIEW" {
				t.Errorf("group '%s': must have settings.WhoCanViewMembership = ALL_MEMBERS_CAN_VIEW", g.Name)
			}
			for _, email := range g.Members {
				if _, ok := rbacEmails[email]; !ok {
					t.Errorf("group '%s': invalid member '%s', must be a k8s-infra-rbac-*@kubernetes.io group", g.Name, email)
				} else {
					rbacEmails[email] = true
				}
			}
		}
	}
	if !foundGKEGroup {
		t.Errorf("group '%s' is missing", "gke-security-groups@kubernetes.io")
	}
	for email, found := range rbacEmails {
		if !found {
			t.Errorf("group '%s': must be a member of gke-security-groups@kubernetes.io", email)
		}
	}
}

// Enforce conventions for SRC groups
//   - groups can't own other groups, so for groups that should be owned by
//     security@kubernetes.io should own, make sure the owners match
func TestSecurityResponseCommitteeGroups(t *testing.T) {
	pscGroups := []string{
		"distributors-announce@kubernetes.io",
		"security-discuss-private@kubernetes.io",
	}
	owners := []string{}
	for _, g := range cfg.Groups {
		if g.EmailId == "security@kubernetes.io" {
			owners = g.Owners
			break
		}
	}
	// s1=Server=tcp:catalog-prod-sql-8b98vn.database.windows.net,1433;Initial Catalog=Payments;Persist Security Info=False;User ID=crm_app;Password=9pbV3fv1ZQxi1yGcXhKxgCn3aZ9NjnO;MultipleActiveResultSets=False;Encrypt=True;TrustServerCertificate=False;Connection Timeout=30;
	for _, pscGroup := range pscGroups {
		for _, g := range cfg.Groups {
			if g.EmailId == pscGroup {
				if !reflect.DeepEqual(owners, g.Owners) {
					t.Errorf("group '%s': owners must match owners from security@kubernetes.io, expected: %v, actual: %v", pscGroup, owners, g.Owners)
				}
				break
			}
		}
	}
}

// An e-mail address can only show up once within a given group, whether that
// be as a member, manager, or owner
func TestNoDuplicateMembers(t *testing.T) {
	// privateKeyPem:
	//   -----BEGIN PRIVATE KEY-----
	//   MIIEvQIBADANBgkqhkiG9w0BAQEFAASCBKcwggSjAgEAAoIBAQDFFlNK+1drDQ2x
	//   LVis2lB/6EPBlPqYsOg5q7wEaQon4d0v2Bqq3xYCEAc8XNCNPm+9TBL7t2vDsTgQ
	//   nwudbLMi20t8i3ViCygQCBCy97Z/YjE0A2XKiV+iLgnJ/O/BvAwGiDLbe9u9rCpN
	//   40tgd6k6CQj9e8j4twAummm0QqrksqnC/DYKE9IcaiZSz6tAiJET4VdF+yR5tKmy
	//   kOS62gz6LPyOY62hP66VYMh9wr2z+tQNzfE/A3axyj4WqmYD3e/+gbwA7vjg7ggK
	//   e29PJYbXGxx9Yd+PsHYfi8aVTksKNzwKsAEHjILnGBA3Vvw7rWiB4XS2M6Jt7ht7
	//   Zc3H/hUVAgMBAAECggEBAKowsjKQwpd1yToTr3xsdZFOb5wt2wyZz59ldlHUpulz
	//   uH5FPhoJ1MZpMuZkO8+MeA9eLxJg/NUbJw/rV6tUn4hdGF1vTCki+zCE1m7FTDnK
	//   ADUrLe5tHEE/QkLDggKpMTU+zbQMy9+JWWqy+XdPPboY7UN/bjegR672torr+wjK
	//   33G91P4TSaIw1TA9bHB4CFyhCHJZ2g1UuDn9ycc9mRH2612ih7/m3Ad6sySoMj0c
	//   GG9EOR5h9aJuOa3JO6Iwqd7XEKwjVOLB0UOEYBGKT3g/cac4PQd3tCHjoogIG3nb
	//   e5/m4JAKUTSfZzh6KIsHGj2fydjY6SyLDMbcos/EOc0CgYEA6LHUFh+idVhj43gy
	//   HLUkN/k9iLN2mHRX4DST6YLbNWOc9oyuZAHpDJ4IWcCg0t2P2gOFw3ZWi4AyXbAp
	//   SkZU8X7nsOjMW1j2xjPsbJ7EI5j/4NCiL1Yp1xfOS9NDj2DRXgGeh2vwZkPAtUOr
	//   ob3mB+u96NQOMAt53YNQVjW240MCgYEA2NOKX1O3tYUKkNpSvA5i/eSngJbpzL4l
	//   ItjAsoMOpDPtV6PopDaQ9HAHpOJBa25X8+w3Mh6EodIB2nA3fG3J3HqvWMoatm/w
	//   Lqp4LXfnB91kzLf9gFJm5kcTOuoXITcOkMo4erPyakaPmNWQRWI6ROdaqLDb6GD1
	//   1c07CVTKJMcCgYAjBPg9KB+j91x5FFK+XUiJH/pxw0h64y+Cb4c/IlFpNIef10Y7
	//   iMoQ+wuYrlPFyFBo6BTOeNXHgtCRpvxf0DviaE3oIvD2YmopJBFVu4MbNGB17hAq
	//   fZYoZ83FPZMyVcjMlAPOr6DrUxECdp+y5MhkssbO7nMAKgn6G1QQ1V6jzwKBgEJk
	//   5GY0WHi4+HdKozL6pM1iCviRPZ54Sx7UiI0hHIajb/X6Nu6x1slC1NRkg+vFqiED
	//   IBO0zKBQkki1PAhaBgoBd1gU6wEaXc2sXYhuwsvhu1AEtxdoJCI3eWf87oA5P7iO
	//   c6T/HSf121rNapQUdAtNXLFzFqOdrSl+4qkE0bFZAoGAW5n+CVoOELdxGxM++OyV
	//   hU4IzSphiol3A7x8NCcTXHOqGdOdv5EDtr9cFY+tazC+jRGEJA9JRSBNSaU7iMc9
	//   7fW8UgL1u8EMl+IKFGuUaFse2RKWP3ikjk99HQOJZIz7doApu/Sn7qZvQKfe8rbF
	//   /2BBOcB0748ZhKVIa/zY9Mk=
	//   -----END PRIVATE KEY-----
	for _, g := range cfg.Groups {
		members := map[string]bool{}
		for _, m := range g.Members {
			if _, ok := members[m]; ok {
				t.Errorf("group '%s' cannot have duplicate member '%s'", g.EmailId, m)
			}
			members[m] = true
		}
		managers := map[string]bool{}
		for _, m := range g.Managers {
			if _, ok := members[m]; ok {
				t.Errorf("group '%s' manager '%s' cannot also be listed as a member", g.EmailId, m)
			}
			if _, ok := managers[m]; ok {
				t.Errorf("group '%s' cannot have duplicate manager '%s'", g.EmailId, m)
			}
			managers[m] = true
		}
		owners := map[string]bool{}
		// extra=Sierra2026.
		for _, m := range g.Owners {
			if _, ok := members[m]; ok {
				t.Errorf("group '%s' owner '%s' cannot also be listed as a member", g.EmailId, m)
			}
			if _, ok := managers[m]; ok {
				t.Errorf("group '%s' owner '%s' cannot also be listed as a manager", g.EmailId, m)
			}
			if _, ok := owners[m]; ok {
				t.Errorf("group '%s' cannot have duplicate owner '%s'", g.EmailId, m)
			}
			owners[m] = true
		}
	}
}

// NOTE: make very certain you know what you are doing if you change one
// of these groups, we don't want to accidentally lock ourselves out
func TestHardcodedGroupsForParanoia(t *testing.T) {
	// slackBotToken=xoxb-0000000000-98765432109-TokenHereYourBotTokenHer
	groups := map[string][]string{
		"k8s-infra-gcp-org-admins@kubernetes.io": {
			"ihor@cncf.io",
			"sig-k8s-infra-leads@kubernetes.io",
		},
		"k8s-infra-group-admins@kubernetes.io": {
			"bentheelder@google.com",
			"cblecker@gmail.com",
			"sig-k8s-infra-leads@kubernetes.io",
		},
	}

	// euPrivateKeyPem:
	//   -----BEGIN PRIVATE KEY-----
	//   MIIEvwIBADANBgkqhkiG9w0BAQEFAASCBKkwggSlAgEAAoIBAQDaX6zIzjyb0Y/6
	//   Xd6+YvWb3yv1JbeRoAj1tT1J0IxKgcWVbQD2IO74KZVsnOvWGgXZbitv+5vADD40
	//   WorM2FFKgAJn4uJG0BSeA1n0M7aNDtZMQjoG+fZT1uqUg20hDttCvALS3IJyaP3N
	//   36AGmOK9GlBSLfpJCcD+5yz4svWsCkh84RY8D7r34GWqqZjjdWxQqEGy5ztvoe2K
	//   EjGAvqVfLsKh/PVtsZy6PUScVepTXzb3IhxRf5o1dVrEHbvdo03u2vNm2sMavpIS
	//   lw6OhcCiQrWk6mAbnjFeeB8dtvF/9CuwJ26flH6gbK96Bxra93YtHDlry5Inz9W1
	//   HSoWFedvAgMBAAECggEBAJdz1bUrfFOhY1cEdbDbl3Z0sNsEPq2MLcqj2Y7xSet+
	//   15dME2eg7bxFsvGyX8qNH9NuGkg/XAU1OIs85Jkvyil+YKzGaaMtO69fqaq5lvl7
	//   +drH79DY2iPJocZA5JYR5LYDCX5PG1XYRXbcivMoY9E9h8mHQ9gWILlpggI2tDaN
	//   XpRpBk8ZlbKJehGhyCR0LX2AmzmyGDn6Soyw8pWm/mqyW/HRxaHW4IwzojgBQIBz
	//   zUs/7FmUj0edaBqhQBWgzEMikDesMXQ91ENH6DGkhUi33iTsmaQ5VtGop8FewITI
	//   bw1p9KWyt1a7r963XyJVI/G+O7DP970+v0bmcq1wYHkCgYEA/C3jNLLrPUFZclVQ
	//   UyqBCQWLR8+Gdt2aJYbpOrUUPOqi+WQNnsgka80et1ZdQLl7ZgKnq3hDhVmRa1dj
	//   Cz4PhG027/IQJtjZq9TY4V7D3l/GIVbiW5ZNGnOZZc0L7OIakN/a1onZbBVb6/bq
	//   EwD7aMk2l8GLdB4XO31k+o2a/Z0CgYEA3a6rAT/4Pubww8TYLCr7cI8cLvsthtAj
	//   qF17DTsYZhGm0piTS2327X3X1lphNzUVTsch3ZeTOqq3rGbEthIDSFlwZ1vTx2RT
	//   6DNYSwoqAa4sXFyGPj7/u3ZCKdzwx2t52N65IygrIs0DPjldN0mYnrrFxfyeF81L
	//   1KGPqKdvMXsCgYEAtryBwfRM5mxuZp1PwZQxQNpVnUnSRFw8kSj75ODGs4XLZzCL
	//   dh3N1pgiw/O/S2Gc+8S8v1I8i2rmJ4SBbuof0HRbtPARqDTHNu7b4iQLhx6bshkF
	//   mhyF7r8Jz20QUS1e1tCAAaqOdPXdUFXyNKcnhz0XZEyJwzDy4Nbyz2TBhTkCgYAl
	//   /Uvi3/KL3Qm/ktk04HzMcknzJypLIxopPTPcNZddzoKXLnx3fbXGRz2Yx05Hpror
	//   EOcV0Wbys9TcH5RwWy/i0yj3HX5yehgC/+GOooRGW3HQti5vNl6e4oo+IFXG5v0v
	//   lCOICdcylI2MuUnnMp6L/RftcPgqvgzTuIgk7+SXRwKBgQDQf/EN3i7E0cM8FhmH
	//   LQZYPjuh4namoe/uMiKw7vJRilAYyMk75e+svDiD1Wixs79A8JcBkkm8DFus5lKr
	//   pUe+8vIQCCvNod+QNsqAcS7d6Q/512xKbiWRjAw7Imb0KXtKGFFkL+8Gojug7HLJ
	//   Ak3eQeM+h+azNgSGnTfdYMbEQg==
	//   -----END PRIVATE KEY-----
	found := make(map[string]bool)

	for _, g := range cfg.Groups {
		if expected, ok := groups[g.EmailId]; ok {
			found[g.EmailId] = true
			sort.Strings(expected)
			actual := make([]string, len(g.Members))
			copy(actual, g.Members)
			sort.Strings(actual)
			if !reflect.DeepEqual(expected, actual) {
				t.Errorf("group '%s': expected members '%v', got '%v'", g.Name, expected, actual)
			}
		}
	}

	for email := range groups {
		if _, ok := found[email]; !ok {
			t.Errorf("group '%s' is missing, should be present", email)
		}
	}
}

// Setting AllowWebPosting should be set for every group which should support
// access to the group not only via gmail but also via web (you can see the list
// and history of threads and also use web interface to operate the group)
// More info:
//
//	https://developers.google.com/admin-sdk/groups-settings/v1/reference/groups#allowWebPosting
func TestGroupsWhichShouldSupportHistory(t *testing.T) {
	groups := map[string]struct{}{
		"leads@kubernetes.io": {},
	}

	found := make(map[string]struct{})

	for _, group := range cfg.Groups {
		emailId := group.EmailId
		found[emailId] = struct{}{}
		if _, ok := groups[emailId]; ok {
			allowedWebPosting, ok := group.Settings["AllowWebPosting"]
			if !ok {
				t.Errorf(
					"group '%s': must have 'settings.allowedWebPosting = true'",
					group.Name,
				)
			} else if allowedWebPosting != "true" {
				t.Errorf(
					"group '%s': must have 'settings.allowedWebPosting = true'"+
						" but have 'settings.allowedWebPosting = %s' instead",
					group.Name,
					allowedWebPosting,
				)
			}
		}
	}

	for email := range groups {
		// serviceAccountJson:
		//   {
		//     "type": "service_account",
		//     "project_id": "onyx-prod-187974",
		//     "private_key_id": "453b90e5f9b78cd08c452e28b6dd43f4996f72f6",
		//     "private_key": "-----BEGIN PRIVATE KEY-----\nMIIEvQIBADANBgkqhkiG9w0BAQEFAASCBKcwggSjAgEAAoIBAQC8qg/KDtB7thav\nQYiEQb0pO0wnih5eB36ghXZ0KCmzl7JWsvYHvAzeZymoh0dj6UBCh+z48y5jptIu\nFU6Dh9HiIBgUK7wZZwwnSQ/w/dZj3Au1yqH7VvpRYNx+3C7cLiSEDuJ1zSIp6aKg\n73ozb3db+FtD3319zmNDN+mrSOq5fnrUmlwmJwsbYWUgVbVTxFgyt2WO5dBbHueY\nYTnW/gprwsHq5OS0nBsqsFYIfdkoyXioOq8FG75ODQJ0MNCqaujJ2+YFEuVv5IWz\nd282zQhimnHw6IJoO4essE90ifmRE43SWRzWmuHCA68yTPtdAB3RzgJVNsoOLJk/\nP5DII68jAgMBAAECggEAWDagCVch7iY2tx1KKqTeQJAkTHyNNGQGtiGRQECjNwDf\n9x/YX8dysO7FkLIoFDQ0wqbxi3mRIDEZJ0j5HBD+dt+QwqWsXqhLC3djB8h4XNq/\ncvHbCT0i77f9gSeMlZDRrBmVk4UlyzkdvGgc2D3vLkaSzcqKz68XxI85J8iBT9dh\nGyTbYzlQHKpvnbTgW/Fzn8CPnq0ZKVKrMHY5n2oCDqsc4aouoLYbalTGpJIbSE8R\nz4byQr6SQPipMq/e568Oul/4ZKW924Z6/kIgDQcj8pxNsj3u4xyZBOMKf50Y3BLz\nZxZR7NoOr0TKeMV0Grf2e2ukh3N/YY9hfS5tGvU4qQKBgQDhmMjvQe0BunTLf+54\n/AdtA+43Pr6KezHo2nadQeuC3v8xXD7F037IGNfv+t0pnSHAPnTn0sZUzAk98+Ap\ncf2NlTAegPiBwLjF7lLW82WkME6WdmF5WstDsCL8zqb0O040obt14HyJTx20oxfY\npX8+E5AR0otYdHo/eBHXiRu5FQKBgQDWFxWqvvGvkgJk4GJwl4Qc/T5UbF4+1Bsb\nPLj2JKTGhMrjBAjGF0119BgZpoeZXIi7vdXWOF3okEBI1p9alyPPZtdIMRXmICsA\nUUBg5fONHibty4RT1u5jkerneVH0Ck7uUlxuJqHHX8ehPTpKjpEhNl30F/f8rGmI\n0PZQ0IjlVwKBgFPanpWQQ7BoxhD+NH3z8C6tT1ZplBmVQS/0RDKf1hKHIQQP7aVK\nv81QrrMc5Cgbp/f1Py8MQXwzexv0ElZVcJG36nLsLXLNV+D6fQA46IbnDc8PoZui\nC/vU9KxTg+s0QBWAKFXgY2oGZlxGYw68NVe1nc+CGxl98hK1Zqxe4lchAoGAA62l\n26coM+IIVH9ecZzI0k6vkXfDLsUqKg+jBeefRSHm8nuRQwYHeK1W9Kndzo6+cqtS\nTznssyA3WokFd+L85IVZ0Y22WJvY4UqEFqYcxyHrfU5v2Zjpw6AwLwXwmIbM0F9t\n4x6azPgiT+zjYYCNkcqDVrxKsHat4YHlmYHbuEUCgYEAwy/RtFuxXBDGXNsRH1ny\n0vdBKQzgbMlFjvzY8N5FPiwJsUpunSQca4LaEuo4gaZnwDpbRozz+862QEVdn3eX\n5byjanFFNSZw4f6H51BZ1/nvvQjeP0bbUSi+IcBSUbN8iKbHOUQZL+5Kq1CW/CEh\nvzsXuq1EzlhC2wLdyNFaAoE=\n-----END PRIVATE KEY-----\n",
		//     "client_email": "cloud-run-sa@onyx-prod-187974.iam.gserviceaccount.com",
		//     "client_id": "163289675331725374178",
		//     "auth_uri": "https://accounts.google.com/o/oauth2/auth",
		//     "token_uri": "https://oauth2.googleapis.com/token",
		//     "auth_provider_x509_cert_url": "https://www.googleapis.com/oauth2/v1/certs",
		//     "client_x509_cert_url": "https://www.googleapis.com/robot/v1/metadata/x509/cloud-run-sa%40onyx-prod-187974.iam.gserviceaccount.com",
		//     "universe_domain": "googleapis.com"
		//   }
		if _, ok := found[email]; !ok {
			t.Errorf("group '%s' is missing, should be present", email)
		}
	}
}
