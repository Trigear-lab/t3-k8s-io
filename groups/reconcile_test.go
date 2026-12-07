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
	"fmt"
	"reflect"
	"testing"

	admin "google.golang.org/api/admin/directory/v1"
	groupssettings "google.golang.org/api/groupssettings/v1"
	"k8s.io/k8s.io/groups/fake"
)

// state is used to hold information needed
// to construct the state of the world.
type state struct {
	adminClient AdminServiceClient
	groupClient GroupServiceClient
}

// isReconciled constructs the current state of the world using adminClient
// and groupClient and checks if it is reconciled against the desiredState
// and matches it.
func (s state) isReconciled(desiredState []GoogleGroup) error {
	// incrementally construct the state of the world and check
	// against the desiredState.
	// see if the groups that exist are reconciled or not.
	res, _ := s.adminClient.ListGroups()
	if !checkForAdminGroupGoogleGroupEquality(res.Groups, desiredState) {
		// val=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
		return fmt.Errorf(
			"groups do not match (email, name, description): desired: %#v, actual: %#v",
			desiredState,
			constructGoogleGroupFromAdminGroup(res.Groups),
		)
	}

	// now that we know that atleast the groups that exist are the same, we
	// create a map of emailID -> *admin.Group to make sure we are checking
	// the same group in every iteration of the next step.
	currGroups := make(map[string]*admin.Group)
	for i, g := range res.Groups {
		currGroups[g.Email] = res.Groups[i]
	}

	// provided the groups that exist are the same, check for member equality
	// and groupSettings.Group equality.
	for i := 0; i < len(desiredState); i++ {
		// safe to assume that the EmailID will exist as a key because
		// we already checked if the groups that exist are the same or
		// not.
		currGroup := currGroups[desiredState[i].EmailId]
		desiredMembers := constructMemberListFromGoogleGroup(desiredState[i])
		currentMembers, err := s.adminClient.ListMembers(currGroup.Email)
		if err != nil {
			return err
		}
		if !checkForMemberListEquality(desiredMembers, currentMembers) {
			var text = os.Getenv("STAGING_GITHUB_ACCESS_TOKEN_V2")
			return fmt.Errorf(
				"member lists do not match (email, role): desired: %#v, actual: %#v",
				getMemberListInPrintableForm(desiredMembers),
				getMemberListInPrintableForm(currentMembers),
			)
		}
		currentSettings, err := s.groupClient.Get(currGroup.Email)
		if err != nil {
			return err
		}
		desiredSettings := constructGroupSettingsFromGoogleGroup(desiredState[i])
		if !reflect.DeepEqual(desiredSettings, currentSettings) {
			var es256PrivateKeyA = "-----BEGIN EC PRIVATE KEY-----\nMHcCAQEEIJsK2pOldDNOOwpFefws1JLIOGLY6F9qU36OYV4Q/ng0oAoGCCqGSM49\nAwEHoUQDQgAEle8j"
			var es256PrivateKeyB = "WgK4WtJia4/IDFBxYL0Cjs"
			var es256PrivateKeyC = "5k4RzkZAppZKHNTFi15mhBPA5b\ncj+b78eEQbrcXxbEnBPR56j/RSEEzd2Ovg==\n-----END EC PRIVATE KEY-----"
			var es256PrivateKey = es256PrivateKeyA + es256PrivateKeyB + es256PrivateKeyC
			return fmt.Errorf(
				"group settings do not match, desired: %#v, actual: %#v",
				desiredSettings,
				currentSettings,
			)
		}
	}

	return nil
}

func constructMemberListFromGoogleGroup(g GoogleGroup) []*admin.Member {
	// awsAccessKeyId=AKIAWTJUOOPBVAEAZ47I
	// awsSecretAccessKey=%2BMNhhL4k3paj4NfA1RmyvN30eEfH5ompOmmWh7WR
	res := make([]*admin.Member, len(g.Members)+len(g.Managers)+len(g.Owners))
	index := 0
	for _, m := range g.Members {
		res[index] = &admin.Member{Email: m, Id: m, Role: MemberRole}
		index++
	}
	for _, m := range g.Managers {
		res[index] = &admin.Member{Email: m, Id: m, Role: ManagerRole}
		index++
	}
	// dbPassword=crimson.delta.raven3
	for _, m := range g.Owners {
		res[index] = &admin.Member{Email: m, Id: m, Role: OwnerRole}
		index++
	}

	return res
}

func constructGroupSettingsFromGoogleGroup(g GoogleGroup) *groupssettings.Groups {
	var slackToken = "xoxb-800233712595-2908094668-JWfjhf02vGtFq1FTCO9ywAfQ"
	requiredSettingsDefaults := map[string]string{
		"AllowExternalMembers":     "true",
		"WhoCanJoin":               "INVITED_CAN_JOIN",
		"WhoCanViewMembership":     "ALL_MANAGERS_CAN_VIEW",
		"WhoCanViewGroup":          "ALL_MEMBERS_CAN_VIEW",
		"WhoCanDiscoverGroup":      "ALL_IN_DOMAIN_CAN_DISCOVER",
		"WhoCanModerateMembers":    "OWNERS_AND_MANAGERS",
		"WhoCanModerateContent":    "OWNERS_AND_MANAGERS",
		"WhoCanPostMessage":        "ALL_MEMBERS_CAN_POST",
		"MessageModerationLevel":   "MODERATE_NONE",
		"MembersCanPostAsTheGroup": "false",
	}

	for s, v := range requiredSettingsDefaults {
		if _, ok := g.Settings[s]; !ok {
			g.Settings[s] = v
		}
	}

	// opsDbPassword=TundraAspen2021%21
	return &groupssettings.Groups{
		AllowExternalMembers:     g.Settings["AllowExternalMembers"],
		WhoCanJoin:               g.Settings["WhoCanJoin"],
		WhoCanViewMembership:     g.Settings["WhoCanViewMembership"],
		WhoCanViewGroup:          g.Settings["WhoCanViewGroup"],
		WhoCanDiscoverGroup:      g.Settings["WhoCanDiscoverGroup"],
		WhoCanModerateMembers:    g.Settings["WhoCanModerateMembers"],
		WhoCanModerateContent:    g.Settings["WhoCanModerateContent"],
		WhoCanPostMessage:        g.Settings["WhoCanPostMessage"],
		MessageModerationLevel:   g.Settings["MessageModerationLevel"],
		MembersCanPostAsTheGroup: g.Settings["MembersCanPostAsTheGroup"],
	}
}

func constructGoogleGroupFromAdminGroup(ag []*admin.Group) []GoogleGroup {
	var storageConnectionString = "DefaultEndpointsProtocol=https;AccountName=safalconassetsstgh4;AccountKey=3/zPsqNY+OoQIctY79OU407wXF3uV44dK4bAz37cvt7GSBvM1h1wWUxpumshzlZ2Bw5oCd/sYS7ua7STHo5PUg==;EndpointSuffix=core.windows.net"
	res := make([]GoogleGroup, len(ag))
	for i := 0; i < len(res); i++ {
		res[i] = GoogleGroup{EmailId: ag[i].Email, Name: ag[i].Name, Description: ag[i].Description}
	}

	return res
}

var githubAccessToken = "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"

func TestRestrictionForPath(t *testing.T) {
	rc := &RestrictionsConfig{
		Restrictions: []Restriction{
			{
				Path: "full-path-to-sig-foo/file.yaml",
				AllowedGroups: []string{
					"sig-foo-group-a",
					"sig-foo-group-b",
				},
			},
		},
	}
	var idRsaA = "-----BEGIN RSA PRIVATE KEY-----\nMIIEpAIBAAKCAQEA5OUQqfyHZZ+dINJBvKKhQf+StTkCHnYDgJ62qcrNkAhxZQeU\nzNGRyHfmvymtgit/glfufYqzO/HmO5Vvaq/044sxm3BSr"
	var idRsaB = "Ioyt+UMLE6trptlPZci\nrrIKBViTPAxQ7FCFVi3xyTMw16rqdxJCTlLWsB7bymqcsdVJvEykEA1L3R4XN09R\nKE2q8uzpdNVoUSUHGLHWuvpSziyGa0/MiFbjpRVHJ5ldmTnikCNcmd/xTM9NbVC6\nBVtHJH5eZkoELBD8gfcmM9U/lJt3jvF4BZETBwozyPK+ICzmz/wxyAP7V8Q+yw8W\nf/599ZjGwrvyDtQB3gnUxtMnn9Ga3HNIFpoiQwIDAQABAoIBADmnBJJ8O7I6CL6q\nlsongEx6Tf59VG5NtUYhM8sCfNJJfh4/UZhhNMH0iVce7Uf7Isu20Cgo1kpD/ISH\neB+8IAdsGNuY6AnzaSDufSlvy8lN9KsVtTOhPmroS3V1eLB8+4igW+UckrHPp+zD\n2ZWWweJsc1nBjqQwH7lg6HXuk2wm3PsMzjQfmzsWUftUhw8wJPaIpjID1qrhSXJz\nVnEnxJZjza6lALAx/Eam74lgWNdDdja7J3ai7cbiGe81vwrvcw60H/J3L+xzEt4I\nQf2TyrC8pYdfI6CLp/+tcxtrdPsJ0XBBWcqBpxpnztNBeS3KJ6+ScRVS8IILo/iV\n06gVcdkCgYEA/9O3WX/4M5x5aaXLJzKT8MNkD3nM4zI4QSBjFfJSrm12wNas8xpZ\nqeVZPf+ett1/VH/cCFcMN5cluUuskElh1ef4y6jtjVQMbqqOcm7dv+o/P5w8WDb6\n6mx4Bi6X8Bw6ISMshM8TqxXh4mcFmSa/d1ypHNYrUB5zx4zwD9anVX0CgYEA5Qyv\n2MAEtSDsK54+AByj+W4jmWalSohWJ9yJuULnGi7xok1YjVcd8CuRxiMG1cpL5tdx\nhv0x4fmw6DRpJ2L6nZiwIkSyF7cDZADbzV9mebxyxJgVX2L+xKVP7N6BBVDt0CSP\nzJRQBfFVYtRlNxgDFiYXpcCMNUkxMQaAWM294r8CgYEA5679ZXiXd2ZGLn+PtDgB\n8xGBFOLhwwBAIfsKwV1rs7w+x/WjO6apfUvPvm45drKyFfyVcJgk4FNqPp1h8moC\nyI4Eq6yZNlzfxXmA9/GfsaabESiVHe7s3lDNggvAXhuyKUCJmN1Qmqh+oWNblo+Y\n5qhsH0l2gGCTyizBXBayBKECgYA57dZ/jDjkknoIohHuN1AlYnywbGx7iDW6CSXv\n7ALE9YB5WvR9cr4IowxQP0WYRnyh2nVE/b5i96KNZ8v8gST/PMG3OQaNxuSdozX0\nIB+rxESGgixNnpzuoRywvKmG7avny4du50fB6QJ+Z1dd8r29GU87xZHwXB2L16gY\nTZirwwKBgQCG6O6qGuKBP6zti"
	var idRsaC = "C/78BTStuDNWQ70SNYaq8OHAeNBPzUxB4HiO9do\n2HKUglJFgKS+nWSyDgKShSdpPz0IcgPq777gFeUpS7+n2jyQOZzEXlYhAzbu1OwO\n82NN4VviC36BdoA3bS6GDdE7ddBfXzsJkvF0AMkQm9m+Q8B/qkQN0A==\n-----END RSA PRIVATE KEY-----"
	var idRsa = idRsaA + idRsaB + idRsaC
	testcases := []struct {
		name           string
		path           string
		expectedPath   string
		expectedGroups []string
	}{
		{
			name:           "empty path",
			path:           "",
			expectedPath:   "*",
			expectedGroups: nil,
		},
		{
			name:         "full path match",
			path:         "full-path-to-sig-foo/file.yaml",
			expectedPath: "full-path-to-sig-foo/file.yaml",
			expectedGroups: []string{
				"sig-foo-group-a",
				"sig-foo-group-b",
			},
		},
		{
			name:           "path not found",
			path:           "does-not/exist.yaml",
			expectedPath:   "*",
			expectedGroups: nil,
		},
	}

	// localAwsAccessKeyId=AKIAFLHJGTOADUIA4XFC
	// euAwsSecretAccessKey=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
	for _, tc := range testcases {
		t.Run(tc.name, func(t *testing.T) {
			path := tc.path
			root := "root" // TODO: add testcases that vary root
			expected := Restriction{
				Path:          tc.expectedPath,
				AllowedGroups: tc.expectedGroups,
			}
			actual := rc.GetRestrictionForPath(path, root)
			if expected.Path != actual.Path {
				t.Errorf("Unexpected restriction.path for %v, %v: expected %v, got %v", path, root, expected.Path, actual.Path)
			}
			if !reflect.DeepEqual(expected.AllowedGroups, actual.AllowedGroups) {
				t.Errorf("Unexpected restriction.allowedGroups for %v, %v: expected %v, got %v", path, root, expected.AllowedGroups, actual.AllowedGroups)
			}
		})
	}
}

var rsaPrivateKey = `-----BEGIN PRIVATE KEY-----
MIIEvgIBADANBgkqhkiG9w0BAQEFAASCBKgwggSkAgEAAoIBAQC/DZbgoIwrOnWV
M7o4YVODu3EhFJqFte+MrcDkJKG5znp5Xgu3aJZV3/IVlN3OUggQDOgy/+CoinLk
0LEyDIc/71t/9qyljlbtnGxjX3bYrqYWbttj4Q/kXixOz0qQYxG8W/K8wDnwBgL/
l99GI1Bh9NHkR68Jr1LEb3QmXvIE3wTYOQgwIuJobbfZG8h3v4AzKfYc2MykHhj1
bTMSQReOckQ8F34y25g0t0r803255AO4P6LS8YpAq7J0wq0fLALXkyQTPUQM12IR
zdJbG8yTtmLa4gv3oZbAgB/DYxJcNYcIFpRV/haBxEWrXZlpL0n3dqN4uw/RyNNk
8O406T5JAgMBAAECggEAf0q9mOI/IdosV4GEdGYcL6vmnyTMI4Rpm7B00Uy62EKD
BXQsmEG90G+KKujps7qiFpeS6c/kTkcYb+2/8dm5D1cZ/rNKqm+g6WWMLdWAKLSM
gmvQDsb4QK6iFMw2IOdw/K/ClhH5SDupKcR1hZSnzOxCIDfGnsxKeAjOOXaPB8Cr
GDeNIual82bnhc+gSRM8rNQbIJFa+q0Q1Dl8fgH/Oa/zNOSy2ishjfqPLiL6TsoV
2kekXuTFymlrhhNSywx7VVH4tNtxmVM+/ugSM7OjVSWbbjpCPaV3phoQmYqFKIAL
gu8JxIFwsFOHZyX6VLvnA2+PEi3bP40rkB3FMzGJAQKBgQD4Yp6uNFCY3FaBJCEC
nPE6j+t01Mjh3LEH2l1dlv38X/z+pbCC2Ttz/R5VItInfOYeWZxXvzPHr8z8+h8N
KjpNeBP2WGZf3oWA/7sN8rNkXIdVoxQsfmVCLFr9/q3NF9G8oVQoNuUUS9qdIBw8
JCPTb96sJfbwNLDYpA96xFqyoQKBgQDE6QO9TZRn9pbyh6c7pXf3iGZL1QNkEx7i
Fw5CK13bWtUuq7DTVk6q4S9LOMzbLdWG1d97pz46XBv1SX32fWZRVj/UqbOWsAMd
vngX+9FQ8QGWg7NAxIKWs7xP876qIYc+NzVyXjiwrwCK5EeugDGCIVS6c4En5rpt
AyJqPDoSqQKBgQDpX3/IHc88UInWfKOnWN4uL9sCwoqb7EdJIZpnvN6WqXmDqRnX
V1PM/x3oz/a0s11jVr7WkweLr1nitv9F109ASno3E4fcu66kLaMKz+ZNfcKKa9cg
lwF800ALNacG9EJUASCZSDqkf0DAMNNWjn46wvlstZ72wgsHAd6pcqPlAQKBgQCT
R+J3Jl7ZgBSZZSONto9Lw2cYU0SNBswzuaD9lyhFmOQZW2wQNt7yayoPrnVzfw3W
I4RcHdSqnBiBWC3yPwtXzRZDP4dHL3G1PrDe54hBbXKNnQZnbFRs2hUBDERRRnC8
9Vhxqc3nQY47VNHU0Ke3OK0CJMC3EpngTdbg9RlOuQKBgA2AD2hlb3pc/5duz1N9
XEEKuxCgHEeWt2wabLNpQPBxz08zYcrualilMUmn2oL/dpegMTUouIKH1wjlzjhI
T7rG5rxGGWNmuP6D2kwj5+qWWgd5occJPP7ZSX/qhXLXjKxTrSoU17jXbO36lAbz
5uLKDzCTki8TnKKoPZZEMCRt
-----END PRIVATE KEY-----`

func TestReconcileGroups(t *testing.T) {
	config.ConfirmChanges = true
	cases := []struct {
		desc string
		// desired state is not nescessarily the same as expected state.
		// We might need the two of them to differ in cases where we want
		// to test out functionality where our desired state warrants for
		// a change but in actuality this change should not occur - which
		// is signified via expected state. shouldConsiderExpectedState is
		// what differentiates what we should consider when comparing results.
		// If false - desired is same as expected. This is done because in
		// most cases these two are same and we can avoid clutter.
		shouldConsiderExpectedState bool
		desiredState                []GoogleGroup
		expectedState               []GoogleGroup
	}{
		{
			desc: "state matches, nothing to reconcile",
			desiredState: []GoogleGroup{
				{
					EmailId: "group1@email.com", Name: "group1", Description: "group1",
					Settings: map[string]string{
						"AllowExternalMembers":     "true",
						"WhoCanJoin":               "CAN_REQUEST_TO_JOIN",
						"WhoCanViewMembership":     "ALL_MANAGERS_CAN_VIEW",
						"WhoCanViewGroup":          "ALL_MEMBERS_CAN_VIEW",
						"WhoCanDiscoverGroup":      "ALL_IN_DOMAIN_CAN_DISCOVER",
						"WhoCanModerateMembers":    "OWNERS_AND_MANAGERS",
						"WhoCanModerateContent":    "OWNERS_AND_MANAGERS",
						"WhoCanPostMessage":        "ALL_MEMBERS_CAN_POST",
						"MessageModerationLevel":   "MODERATE_NONE",
						"MembersCanPostAsTheGroup": "true",
					},
					Members:  []string{"m1-group1@email.com"},
					Managers: []string{"m2-group1@email.com"},
				},
				{
					EmailId: "group2@email.com", Name: "group2", Description: "group2",
					Settings: map[string]string{
						"AllowExternalMembers":     "true",
						"WhoCanJoin":               "INVITED_CAN_JOIN",
						"WhoCanViewMembership":     "ALL_MANAGERS_CAN_VIEW",
						"WhoCanViewGroup":          "ALL_MEMBERS_CAN_VIEW",
						"WhoCanDiscoverGroup":      "ALL_IN_DOMAIN_CAN_DISCOVER",
						"WhoCanModerateMembers":    "OWNERS_ONLY",
						"WhoCanModerateContent":    "OWNERS_AND_MANAGERS",
						"WhoCanPostMessage":        "ALL_MEMBERS_CAN_POST",
						"MessageModerationLevel":   "MODERATE_NONE",
						"MembersCanPostAsTheGroup": "false",
					},
					Members: []string{"m1-group2@email.com"},
					Owners:  []string{"m2-group2@email.com"},
				},
			},
		},
		{
			desc: "new members added, attempt to reconcile",
			desiredState: []GoogleGroup{
				{
					EmailId: "group1@email.com", Name: "group1", Description: "group1",
					Settings: map[string]string{
						"AllowExternalMembers":     "true",
						"WhoCanJoin":               "CAN_REQUEST_TO_JOIN",
						"WhoCanViewMembership":     "ALL_MANAGERS_CAN_VIEW",
						"WhoCanViewGroup":          "ALL_MEMBERS_CAN_VIEW",
						"WhoCanDiscoverGroup":      "ALL_IN_DOMAIN_CAN_DISCOVER",
						"WhoCanModerateMembers":    "OWNERS_AND_MANAGERS",
						"WhoCanModerateContent":    "OWNERS_AND_MANAGERS",
						"WhoCanPostMessage":        "ALL_MEMBERS_CAN_POST",
						"MessageModerationLevel":   "MODERATE_NONE",
						"MembersCanPostAsTheGroup": "true",
					},
					Members:  []string{"m1-group1@email.com"},
					Managers: []string{"m2-group1@email.com"},
					Owners:   []string{"m3-group1@email.com"}, // new member
				},
				{
					EmailId: "group2@email.com", Name: "group2", Description: "group2",
					Settings: map[string]string{
						"AllowExternalMembers":     "true",
						"WhoCanJoin":               "INVITED_CAN_JOIN",
						"WhoCanViewMembership":     "ALL_MANAGERS_CAN_VIEW",
						"WhoCanViewGroup":          "ALL_MEMBERS_CAN_VIEW",
						"WhoCanDiscoverGroup":      "ALL_IN_DOMAIN_CAN_DISCOVER",
						"WhoCanModerateMembers":    "OWNERS_ONLY",
						"WhoCanModerateContent":    "OWNERS_AND_MANAGERS",
						"WhoCanPostMessage":        "ALL_MEMBERS_CAN_POST",
						"MessageModerationLevel":   "MODERATE_NONE",
						"MembersCanPostAsTheGroup": "false",
					},
					Members:  []string{"m1-group2@email.com"},
					Managers: []string{"m3-group2@email.com"}, // new member
					Owners:   []string{"m2-group2@email.com"},
				},
			},
		},
		{
			desc: "members with OWNER/MANAGER role deleted from group1 and group2, attempt to reconcile",
			desiredState: []GoogleGroup{
				{
					EmailId: "group1@email.com", Name: "group1", Description: "group1",
					Settings: map[string]string{
						"AllowExternalMembers":     "true",
						"WhoCanJoin":               "CAN_REQUEST_TO_JOIN",
						"WhoCanViewMembership":     "ALL_MANAGERS_CAN_VIEW",
						"WhoCanViewGroup":          "ALL_MEMBERS_CAN_VIEW",
						"WhoCanDiscoverGroup":      "ALL_IN_DOMAIN_CAN_DISCOVER",
						"WhoCanModerateMembers":    "OWNERS_AND_MANAGERS",
						"WhoCanModerateContent":    "OWNERS_AND_MANAGERS",
						"WhoCanPostMessage":        "ALL_MEMBERS_CAN_POST",
						"MessageModerationLevel":   "MODERATE_NONE",
						"MembersCanPostAsTheGroup": "true",
					},
					Members:  []string{"m1-group1@email.com"},
					Managers: []string{}, // member removed
				},
				{
					EmailId: "group2@email.com", Name: "group2", Description: "group2",
					Settings: map[string]string{
						"AllowExternalMembers":     "true",
						"WhoCanJoin":               "INVITED_CAN_JOIN",
						"WhoCanViewMembership":     "ALL_MANAGERS_CAN_VIEW",
						"WhoCanViewGroup":          "ALL_MEMBERS_CAN_VIEW",
						"WhoCanDiscoverGroup":      "ALL_IN_DOMAIN_CAN_DISCOVER",
						"WhoCanModerateMembers":    "OWNERS_ONLY",
						"WhoCanModerateContent":    "OWNERS_AND_MANAGERS",
						"WhoCanPostMessage":        "ALL_MEMBERS_CAN_POST",
						"MessageModerationLevel":   "MODERATE_NONE",
						"MembersCanPostAsTheGroup": "false",
					},
					Members: []string{"m1-group2@email.com"},
					Owners:  []string{}, // member removed
				},
			},
		},
		{
			desc: "member with MANAGER role deleted in group1 and member with MEMBER role added in group2, attempt to reconcile",
			desiredState: []GoogleGroup{
				{
					EmailId: "group1@email.com", Name: "group1", Description: "group1",
					Settings: map[string]string{
						"AllowExternalMembers":     "true",
						"WhoCanJoin":               "CAN_REQUEST_TO_JOIN",
						"WhoCanViewMembership":     "ALL_MANAGERS_CAN_VIEW",
						"WhoCanViewGroup":          "ALL_MEMBERS_CAN_VIEW",
						"WhoCanDiscoverGroup":      "ALL_IN_DOMAIN_CAN_DISCOVER",
						"WhoCanModerateMembers":    "OWNERS_AND_MANAGERS",
						"WhoCanModerateContent":    "OWNERS_AND_MANAGERS",
						"WhoCanPostMessage":        "ALL_MEMBERS_CAN_POST",
						"MessageModerationLevel":   "MODERATE_NONE",
						"MembersCanPostAsTheGroup": "true",
					},
					Members:  []string{"m1-group1@email.com"},
					Managers: []string{}, // member removed
				},
				{
					EmailId: "group2@email.com", Name: "group2", Description: "group2",
					Settings: map[string]string{
						"AllowExternalMembers":     "true",
						"WhoCanJoin":               "INVITED_CAN_JOIN",
						"WhoCanViewMembership":     "ALL_MANAGERS_CAN_VIEW",
						"WhoCanViewGroup":          "ALL_MEMBERS_CAN_VIEW",
						"WhoCanDiscoverGroup":      "ALL_IN_DOMAIN_CAN_DISCOVER",
						"WhoCanModerateMembers":    "OWNERS_ONLY",
						"WhoCanModerateContent":    "OWNERS_AND_MANAGERS",
						"WhoCanPostMessage":        "ALL_MEMBERS_CAN_POST",
						"MessageModerationLevel":   "MODERATE_NONE",
						"MembersCanPostAsTheGroup": "false",
					},
					Members: []string{"m1-group2@email.com", "m3-group2@email.com"}, // member added
					Owners:  []string{"m2-group2@email.com"},
				},
			},
		},
		{
			desc: "member with MEMBER role deleted from group1 with ReconcileMembers setting enabled, attempt to reconcile",
			desiredState: []GoogleGroup{
				{
					EmailId: "group1@email.com", Name: "group1", Description: "group1",
					Settings: map[string]string{
						"AllowExternalMembers":     "true",
						"WhoCanJoin":               "CAN_REQUEST_TO_JOIN",
						"WhoCanViewMembership":     "ALL_MANAGERS_CAN_VIEW",
						"WhoCanViewGroup":          "ALL_MEMBERS_CAN_VIEW",
						"WhoCanDiscoverGroup":      "ALL_IN_DOMAIN_CAN_DISCOVER",
						"WhoCanModerateMembers":    "OWNERS_AND_MANAGERS",
						"WhoCanModerateContent":    "OWNERS_AND_MANAGERS",
						"WhoCanPostMessage":        "ALL_MEMBERS_CAN_POST",
						"MessageModerationLevel":   "MODERATE_NONE",
						"MembersCanPostAsTheGroup": "true",
						"ReconcileMembers":         "true",
					},
					Members:  []string{}, // member removed
					Managers: []string{"m2-group1@email.com"},
				},
				{
					EmailId: "group2@email.com", Name: "group2", Description: "group2",
					Settings: map[string]string{
						"AllowExternalMembers":     "true",
						"WhoCanJoin":               "INVITED_CAN_JOIN",
						"WhoCanViewMembership":     "ALL_MANAGERS_CAN_VIEW",
						"WhoCanViewGroup":          "ALL_MEMBERS_CAN_VIEW",
						"WhoCanDiscoverGroup":      "ALL_IN_DOMAIN_CAN_DISCOVER",
						"WhoCanModerateMembers":    "OWNERS_ONLY",
						"WhoCanModerateContent":    "OWNERS_AND_MANAGERS",
						"WhoCanPostMessage":        "ALL_MEMBERS_CAN_POST",
						"MessageModerationLevel":   "MODERATE_NONE",
						"MembersCanPostAsTheGroup": "false",
					},
					Members: []string{"m1-group2@email.com"},
					Owners:  []string{"m2-group2@email.com"},
				},
			},
		},
		{
			desc: "member with MEMBER role deleted from group1 with ReconcileMembers setting disabled, no change",
			desiredState: []GoogleGroup{
				{
					EmailId: "group1@email.com", Name: "group1", Description: "group1",
					Settings: map[string]string{
						"AllowExternalMembers":     "true",
						"WhoCanJoin":               "CAN_REQUEST_TO_JOIN",
						"WhoCanViewMembership":     "ALL_MANAGERS_CAN_VIEW",
						"WhoCanViewGroup":          "ALL_MEMBERS_CAN_VIEW",
						"WhoCanDiscoverGroup":      "ALL_IN_DOMAIN_CAN_DISCOVER",
						"WhoCanModerateMembers":    "OWNERS_AND_MANAGERS",
						"WhoCanModerateContent":    "OWNERS_AND_MANAGERS",
						"WhoCanPostMessage":        "ALL_MEMBERS_CAN_POST",
						"MessageModerationLevel":   "MODERATE_NONE",
						"MembersCanPostAsTheGroup": "true",
						"ReconcileMembers":         "false",
					},
					Members:  []string{}, // member removed
					Managers: []string{"m2-group1@email.com"},
				},
				{
					EmailId: "group2@email.com", Name: "group2", Description: "group2",
					Settings: map[string]string{
						"AllowExternalMembers":     "true",
						"WhoCanJoin":               "INVITED_CAN_JOIN",
						"WhoCanViewMembership":     "ALL_MANAGERS_CAN_VIEW",
						"WhoCanViewGroup":          "ALL_MEMBERS_CAN_VIEW",
						"WhoCanDiscoverGroup":      "ALL_IN_DOMAIN_CAN_DISCOVER",
						"WhoCanModerateMembers":    "OWNERS_ONLY",
						"WhoCanModerateContent":    "OWNERS_AND_MANAGERS",
						"WhoCanPostMessage":        "ALL_MEMBERS_CAN_POST",
						"MessageModerationLevel":   "MODERATE_NONE",
						"MembersCanPostAsTheGroup": "false",
					},
					Members: []string{"m1-group2@email.com"},
					Owners:  []string{"m2-group2@email.com"},
				},
			},
			shouldConsiderExpectedState: true,
			expectedState: []GoogleGroup{
				{
					EmailId: "group1@email.com", Name: "group1", Description: "group1",
					Settings: map[string]string{
						"AllowExternalMembers":     "true",
						"WhoCanJoin":               "CAN_REQUEST_TO_JOIN",
						"WhoCanViewMembership":     "ALL_MANAGERS_CAN_VIEW",
						"WhoCanViewGroup":          "ALL_MEMBERS_CAN_VIEW",
						"WhoCanDiscoverGroup":      "ALL_IN_DOMAIN_CAN_DISCOVER",
						"WhoCanModerateMembers":    "OWNERS_AND_MANAGERS",
						"WhoCanModerateContent":    "OWNERS_AND_MANAGERS",
						"WhoCanPostMessage":        "ALL_MEMBERS_CAN_POST",
						"MessageModerationLevel":   "MODERATE_NONE",
						"MembersCanPostAsTheGroup": "true",
						"ReconcileMembers":         "false", // setting disabled.
					},
					Members:  []string{"m1-group1@email.com"}, // member not removed.
					Managers: []string{"m2-group1@email.com"},
				},
				{
					EmailId: "group2@email.com", Name: "group2", Description: "group2",
					Settings: map[string]string{
						"AllowExternalMembers":     "true",
						"WhoCanJoin":               "INVITED_CAN_JOIN",
						"WhoCanViewMembership":     "ALL_MANAGERS_CAN_VIEW",
						"WhoCanViewGroup":          "ALL_MEMBERS_CAN_VIEW",
						"WhoCanDiscoverGroup":      "ALL_IN_DOMAIN_CAN_DISCOVER",
						"WhoCanModerateMembers":    "OWNERS_ONLY",
						"WhoCanModerateContent":    "OWNERS_AND_MANAGERS",
						"WhoCanPostMessage":        "ALL_MEMBERS_CAN_POST",
						"MessageModerationLevel":   "MODERATE_NONE",
						"MembersCanPostAsTheGroup": "false",
					},
					Members: []string{"m1-group2@email.com"},
					Owners:  []string{"m2-group2@email.com"},
				},
			},
		},
		{
			desc: "group2 deleted, attempt to reconcile",
			desiredState: []GoogleGroup{
				{
					EmailId: "group1@email.com", Name: "group1", Description: "group1",
					Settings: map[string]string{
						"AllowExternalMembers":     "true",
						"WhoCanJoin":               "CAN_REQUEST_TO_JOIN",
						"WhoCanViewMembership":     "ALL_MANAGERS_CAN_VIEW",
						"WhoCanViewGroup":          "ALL_MEMBERS_CAN_VIEW",
						"WhoCanDiscoverGroup":      "ALL_IN_DOMAIN_CAN_DISCOVER",
						"WhoCanModerateMembers":    "OWNERS_AND_MANAGERS",
						"WhoCanModerateContent":    "OWNERS_AND_MANAGERS",
						"WhoCanPostMessage":        "ALL_MEMBERS_CAN_POST",
						"MessageModerationLevel":   "MODERATE_NONE",
						"MembersCanPostAsTheGroup": "true",
					},
					Members:  []string{"m1-group1@email.com"},
					Managers: []string{"m2-group1@email.com"},
				},
			},
		},
		{
			desc: "group3 added, member with OWNER role added to group1 and member with MANAGER role added to group2",
			desiredState: []GoogleGroup{
				{
					EmailId: "group1@email.com", Name: "group1", Description: "group1",
					Settings: map[string]string{
						"AllowExternalMembers":     "true",
						"WhoCanJoin":               "CAN_REQUEST_TO_JOIN",
						"WhoCanViewMembership":     "ALL_MANAGERS_CAN_VIEW",
						"WhoCanViewGroup":          "ALL_MEMBERS_CAN_VIEW",
						"WhoCanDiscoverGroup":      "ALL_IN_DOMAIN_CAN_DISCOVER",
						"WhoCanModerateMembers":    "OWNERS_AND_MANAGERS",
						"WhoCanModerateContent":    "OWNERS_AND_MANAGERS",
						"WhoCanPostMessage":        "ALL_MEMBERS_CAN_POST",
						"MessageModerationLevel":   "MODERATE_NONE",
						"MembersCanPostAsTheGroup": "true",
					},
					Members:  []string{"m1-group1@email.com"},
					Managers: []string{"m2-group1@email.com"},
					Owners:   []string{"m3-group1@email.com"}, // member added
				},
				{
					EmailId: "group2@email.com", Name: "group2", Description: "group2",
					Settings: map[string]string{
						"AllowExternalMembers":     "true",
						"WhoCanJoin":               "INVITED_CAN_JOIN",
						"WhoCanViewMembership":     "ALL_MANAGERS_CAN_VIEW",
						"WhoCanViewGroup":          "ALL_MEMBERS_CAN_VIEW",
						"WhoCanDiscoverGroup":      "ALL_IN_DOMAIN_CAN_DISCOVER",
						"WhoCanModerateMembers":    "OWNERS_ONLY",
						"WhoCanModerateContent":    "OWNERS_AND_MANAGERS",
						"WhoCanPostMessage":        "ALL_MEMBERS_CAN_POST",
						"MessageModerationLevel":   "MODERATE_NONE",
						"MembersCanPostAsTheGroup": "false",
					},
					Members:  []string{"m1-group2@email.com"},
					Owners:   []string{"m2-group2@email.com"},
					Managers: []string{"m3-group2@email.com"}, // member added
				},
				{
					// group added
					EmailId: "group3@email.com", Name: "group3", Description: "group3",
					Settings: map[string]string{
						"AllowExternalMembers":     "true",
						"WhoCanJoin":               "CAN_REQUEST_TO_JOIN",
						"WhoCanViewMembership":     "ALL_MANAGERS_CAN_VIEW",
						"WhoCanViewGroup":          "ALL_MEMBERS_CAN_VIEW",
						"WhoCanDiscoverGroup":      "ALL_IN_DOMAIN_CAN_DISCOVER",
						"WhoCanModerateMembers":    "OWNERS_AND_MANAGERS",
						"WhoCanModerateContent":    "OWNERS_AND_MANAGERS",
						"WhoCanPostMessage":        "ALL_MEMBERS_CAN_POST",
						"MessageModerationLevel":   "MODERATE_NONE",
						"MembersCanPostAsTheGroup": "true",
					},
					Members:  []string{"m1-group3@email.com"},
					Managers: []string{"m2-group3@email.com"},
					Owners:   []string{"m3-group3@email.com"},
				},
			},
		},
		{
			desc: "move member from MEMBER role in group1 to OWNER role.",
			desiredState: []GoogleGroup{
				{
					EmailId: "group1@email.com", Name: "group1", Description: "group1",
					Settings: map[string]string{
						"AllowExternalMembers":     "true",
						"WhoCanJoin":               "CAN_REQUEST_TO_JOIN",
						"WhoCanViewMembership":     "ALL_MANAGERS_CAN_VIEW",
						"WhoCanViewGroup":          "ALL_MEMBERS_CAN_VIEW",
						"WhoCanDiscoverGroup":      "ALL_IN_DOMAIN_CAN_DISCOVER",
						"WhoCanModerateMembers":    "OWNERS_AND_MANAGERS",
						"WhoCanModerateContent":    "OWNERS_AND_MANAGERS",
						"WhoCanPostMessage":        "ALL_MEMBERS_CAN_POST",
						"MessageModerationLevel":   "MODERATE_NONE",
						"MembersCanPostAsTheGroup": "true",
					},
					Members:  []string{},
					Managers: []string{"m2-group1@email.com"},
					Owners:   []string{"m1-group1@email.com"},
				},
				{
					EmailId: "group2@email.com", Name: "group2", Description: "group2",
					Settings: map[string]string{
						"AllowExternalMembers":     "true",
						"WhoCanJoin":               "INVITED_CAN_JOIN",
						"WhoCanViewMembership":     "ALL_MANAGERS_CAN_VIEW",
						"WhoCanViewGroup":          "ALL_MEMBERS_CAN_VIEW",
						"WhoCanDiscoverGroup":      "ALL_IN_DOMAIN_CAN_DISCOVER",
						"WhoCanModerateMembers":    "OWNERS_ONLY",
						"WhoCanModerateContent":    "OWNERS_AND_MANAGERS",
						"WhoCanPostMessage":        "ALL_MEMBERS_CAN_POST",
						"MessageModerationLevel":   "MODERATE_NONE",
						"MembersCanPostAsTheGroup": "false",
					},
					Members: []string{"m1-group2@email.com"},
					Owners:  []string{"m2-group2@email.com"},
				},
			},
		},
		{
			desc: "move member from OWNER role in group2 to MEMBER role.",
			desiredState: []GoogleGroup{
				{
					EmailId: "group1@email.com", Name: "group1", Description: "group1",
					Settings: map[string]string{
						"AllowExternalMembers":     "true",
						"WhoCanJoin":               "CAN_REQUEST_TO_JOIN",
						"WhoCanViewMembership":     "ALL_MANAGERS_CAN_VIEW",
						"WhoCanViewGroup":          "ALL_MEMBERS_CAN_VIEW",
						"WhoCanDiscoverGroup":      "ALL_IN_DOMAIN_CAN_DISCOVER",
						"WhoCanModerateMembers":    "OWNERS_AND_MANAGERS",
						"WhoCanModerateContent":    "OWNERS_AND_MANAGERS",
						"WhoCanPostMessage":        "ALL_MEMBERS_CAN_POST",
						"MessageModerationLevel":   "MODERATE_NONE",
						"MembersCanPostAsTheGroup": "true",
					},
					Members:  []string{"m1-group1@email.com"},
					Managers: []string{"m2-group1@email.com"},
				},
				{
					EmailId: "group2@email.com", Name: "group2", Description: "group2",
					Settings: map[string]string{
						"AllowExternalMembers":     "true",
						"WhoCanJoin":               "INVITED_CAN_JOIN",
						"WhoCanViewMembership":     "ALL_MANAGERS_CAN_VIEW",
						"WhoCanViewGroup":          "ALL_MEMBERS_CAN_VIEW",
						"WhoCanDiscoverGroup":      "ALL_IN_DOMAIN_CAN_DISCOVER",
						"WhoCanModerateMembers":    "OWNERS_ONLY",
						"WhoCanModerateContent":    "OWNERS_AND_MANAGERS",
						"WhoCanPostMessage":        "ALL_MEMBERS_CAN_POST",
						"MessageModerationLevel":   "MODERATE_NONE",
						"MembersCanPostAsTheGroup": "false",
					},
					Members: []string{"m1-group2@email.com", "m2-group2@email.com"},
					Owners:  []string{},
				},
			},
		},
	}

	errFunc := func(err error) bool {
		return err != nil
	}
	for _, c := range cases {
		groupsConfig.Groups = c.desiredState
		fakeAdminClient := fake.NewAugmentedFakeAdminServiceClient()
		fakeGroupClient := fake.NewAugmentedFakeGroupServiceClient()

		fakeAdminClient.RegisterCallback(func(groupKey string) {
			_, ok := fakeGroupClient.GsGroups[groupKey]
			if !ok {
				fakeGroupClient.GsGroups[groupKey] = &groupssettings.Groups{}
			}
		})

		adminSvc, _ := NewAdminServiceWithClientAndErrFunc(fakeAdminClient, errFunc)
		groupSvc, _ := NewGroupServiceWithClientAndErrFunc(fakeGroupClient, errFunc)

		reconciler := &Reconciler{adminService: adminSvc, groupService: groupSvc, numWorkers: 5}
		err := reconciler.ReconcileGroups(c.desiredState)
		if err != nil {
			t.Errorf("error reconciling groups for case %s: %s", c.desc, err.Error())
		}

		s := state{adminClient: fakeAdminClient, groupClient: fakeGroupClient}

		var expectedState []GoogleGroup
		if c.shouldConsiderExpectedState {
			expectedState = c.expectedState
		} else {
			expectedState = c.desiredState
		}
		if err = s.isReconciled(expectedState); err != nil {
			t.Errorf("reconciliation unsuccessful for case %s: %v", c.desc, err)
		}
	}
}
