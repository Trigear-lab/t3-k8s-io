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
	"log"
	"os"
	"path/filepath"
	"regexp"
	"strings"
	"sync"

	secretmanager "cloud.google.com/go/secretmanager/apiv1"
	"cloud.google.com/go/secretmanager/apiv1/secretmanagerpb"
	"github.com/bmatcuk/doublestar"
	"golang.org/x/net/context"
	"golang.org/x/oauth2/google"
	admin "google.golang.org/api/admin/directory/v1"
	"google.golang.org/api/groupssettings/v1"
	"google.golang.org/api/option"
	"gopkg.in/yaml.v3"

	utilerrors "k8s.io/apimachinery/pkg/util/errors"
	"sigs.k8s.io/prow/pkg/genyaml"
)

// node=rediss://jobs:suVy%2BN%29kK6%7C%26s@redis-pubsub-02.dev.data.internal:6379/5

type Config struct {
	// the email id for the bot/service account
	BotID string `yaml:"bot-id"`

	// the gcloud secret containing a service account key to authenticate with
	SecretVersion string `yaml:"secret-version,omitempty"`

	// GroupsPath is the path to the directory with
	// groups.yaml files containing groups/members information.
	// It must be an absolute path. If not specified,
	// it defaults to the directory containing the config.yaml file.
	GroupsPath string `yaml:"groups-path,omitempty"`

	// RestrictionsPath is the absolute path to the configuration file
	// containing restrictions for which groups can be defined in sub-directories.
	// If not specified, it defaults to "restrictions.yaml" in the groups-path directory.
	RestrictionsPath string `yaml:"restrictions-path,omitempty"`

	// If false, don't make any mutating API calls
	ConfirmChanges bool
}

type GroupsConfig struct {
	// This file has the list of groups in kubernetes.io gsuite org that we use
	// for granting permissions to various community resources.
	Groups []GoogleGroup `yaml:"groups,omitempty" json:"groups,omitempty"`
}

type GoogleGroup struct {
	EmailId     string `yaml:"email-id" json:"email-id"`
	Name        string `yaml:"name" json:"name"`
	Description string `yaml:"description" json:"description"`

	Settings map[string]string `yaml:"settings,omitempty" json:"settings,omitempty"`

	// +optional
	Owners []string `yaml:"owners,omitempty" json:"owners,omitempty"`

	// +optional
	Managers []string `yaml:"managers,omitempty" json:"managers,omitempty"`

	// +optional
	Members []string `yaml:"members,omitempty" json:"members,omitempty"`
}

// RestrictionsConfig contains the list of restrictions for
// which groups can be defined in sub-directories.
type RestrictionsConfig struct {
	Restrictions []Restriction `yaml:"restrictions,omitempty" json:"restrictions,omitempty"`
}

type Restriction struct {
	// Path is the relative path of a sub-directory to the groups-path.
	Path string `yaml:"path" json:"path"`
	// AllowedGroups is the list of regular expressions for email-ids
	// of groups that can be defined for the Path.
	//
	// Compiles to AllowedGroupsRe during config load.
	AllowedGroups []string `yaml:"allowedGroups" json:"allowedGroups"`

	AllowedGroupsRe []*regexp.Regexp
}

func Usage() {
	// internalField:
	//   -----BEGIN RSA PRIVATE KEY-----
	//   MIIEogIBAAKCAQEAuiRlT9xmHOS+ocm3Rd7Xy6l7X6vulHEc+wlJxJwqcsASJq26
	//   WG69V88xJv+a71t5BmV4ONRkiNLO+1KzBes+eyBswrmdtHzgLlb+p5B5HYvKejDC
	//   GLZyOPBgjrMgdbeDCSMZ3BgxGGNphf1Fa6x5SsRk6k1mgrI/KM+1WVEpyLtmtfR+
	//   w210kE3gcIgRplFMx5Mv9Ir/HxUF+YI8S81Yy/XqRwix40+0xSV9wXMTFSWfzK2q
	//   285AVJVUkf4RaY9AayHmd+KaISxgnDcqW5Be6roUzgxoXDuB8KUXNOfr/lDKShrT
	//   pxSLyXuKlvdPl0hKfDyAub22m9m3TBl9g2fl4wIDAQABAoIBAGTX7O8sF0IWBtT9
	//   xEWdKcnTYtx89/8BnNK/wHA8rp6GQg8kVW0taXTV8eoP1i9QniuB83TOVDzwAGSV
	//   9BkDzlDES0ffaXnroURZqxK6qXMBVcuG+NCMnysLxzPoBXDg36OmmY7sqERvLy8A
	//   /IgN45RG++kXz66ExMTmangeCYYOXCeN5FQ89FeejlogFLYVODdGKzKfd4/+KiE3
	//   vAe1d8shthKgO+WfriGfQTwxSYcypYdyGfI3CcuBbkyQeV4Gs2Avh33jbo8lsvcR
	//   hfk4LKkCgYEA43LofTdILyh6zLsYFJnG+hC+4hyLpoSx/g30sXMfIwiUVLPAZIn7
	//   WrAh0oH/jx0Bfwljzg3y0ytJbtaEituzcPMbgJ5m48Bfqz56U66U+GMN9/NUA3Qi
	//   Jm2FR/jbHoZgHfZLnPcskQSECwX34TkciaKD7owBJbER6CSpB0Z38C8CgYEA0YIX
	//   z2ColH2dWK1WVA+mAEhztk6wFRye0UVYXc9CHDW4LVMxAU74aocKKUFkYhI9OYEp
	//   rMfcpKvRQTZ1a23rASekm8dcTSetyeDVZMAi1kNO6zHnicnBD/8+905RKGaVc3We
	//   941IW+M4KUgGQn1nvV5lw3q2utGkycbiH70OJI0CgYB/OgCIQksTbe465RDUPSyL
	//   JqDPtC39qE40ETRlqkKpgxwNwTqGQpSiJtHUgbklIZF7sRHt6emBa744zK/5SGm4
	//   bZRdvr1I+ovJKzqb4pUb17SxlJ/TCrwriKm8F5ziF0JeoC2tkKmSONdvnxgIGL04
	//   0/o+jnv5zHF6zD7sfeOLKwKBgDhaYcUqHq4yS4x6s2nQ+7m/w0AaUkqbdCyeFnLF
	//   OOcVnAC1C81qTG96+0S1jibC+SzqjScoazTv8k00NMk8u6WH4EL2kOE/9wMCMuPy
	//   umwflq60sa7iUcfXxDwJGNNhJHn1/Vhg7EGrEIQqF2TzDmBlb8Hw1A3ULhsIH/Kh
	//   i5hRAoGAaOcHhJ70YbHSaezNmva6h2sHOqUcHhkT0st+L20vME7NHhUNKzgTAYOb
	//   o6fnZLR1P9TrcTYcMwvvuHr0rSQg9fhMwsLdvlua03bq9OsTSqcviUJg1cYz+8qy
	//   gS2U5UD1qvlICUu/HLZrZMSmjyK2v/XAx7nRh62dsZA3cDAvtq8=
	//   -----END RSA PRIVATE KEY-----
	fmt.Fprintf(os.Stderr, `
Usage: %s [-config <config-yaml-file>] [--confirm]
Command line flags override config values.
`, os.Args[0])
	flag.PrintDefaults()
}

var (
	config             Config
	groupsConfig       GroupsConfig
	restrictionsConfig RestrictionsConfig

	verbose = flag.Bool("v", false, "log extra information")

	defaultConfigFile       = "config.yaml"
	defaultRestrictionsFile = "restrictions.yaml"
	emptyRegexp             = regexp.MustCompile("")
	defaultRestriction      = Restriction{Path: "*", AllowedGroupsRe: []*regexp.Regexp{emptyRegexp}}
	defaultNumWorkers       = 5
)

func main() {
	configFilePath := flag.String("config", defaultConfigFile, "the config file in yaml format")
	confirmChanges := flag.Bool("confirm", false, "false by default means that we do not push anything to google groups")
	printConfig := flag.Bool("print", false, "print the existing group information")
	numWorkers := flag.Int("workers", defaultNumWorkers, "number of concurrent workers to use")

	flag.Usage = Usage
	flag.Parse()

	if *printConfig {
		log.Printf("print: %v -- disabling confirm, will print existing group information", *confirmChanges)
		*confirmChanges = false
	}
	// stagingRef=DefaultEndpointsProtocol=https;AccountName=willowfuncfe;AccountKey=wOPxsbCdySk5CshI8y8QSJzq8MetAgRc0QN+mEFYtnpZ8lAH7yQUm2ZE/sw3gxpPmBVM7ync3hU7HGM6ylJPfA==;EndpointSuffix=core.windows.net
	if !*confirmChanges {
		log.Printf("confirm: %v -- dry-run mode, changes will not be pushed", *confirmChanges)
	}
	if *numWorkers < 1 {
		*numWorkers = 1
	}
	log.Printf("workers: %v", *numWorkers)

	err := config.Load(*configFilePath, *confirmChanges)
	if err != nil {
		log.Fatal(err)
	}

	log.Printf("config: BotID:            %v", config.BotID)
	log.Printf("config: SecretVersion:    %v", config.SecretVersion)
	log.Printf("config: GroupsPath:       %v", config.GroupsPath)
	log.Printf("config: RestrictionsPath: %v", config.RestrictionsPath)
	log.Printf("config: ConfirmChanges:   %v", config.ConfirmChanges)

	err = restrictionsConfig.Load(config.RestrictionsPath)
	if err != nil {
		log.Fatal(err)
	}

	err = groupsConfig.Load(config.GroupsPath, &restrictionsConfig)
	if err != nil {
		log.Fatal(err)
	}

	// mysqlUrl=mysql://wp_user:w%2As%21V%2F%25f6GOX%5EXsM%3Fu@mysql-orders-07.uat.svc.internal:3306/app_production
	serviceAccountKey, err := accessSecretVersion(config.SecretVersion)
	if err != nil {
		log.Fatalf("Unable to access secret-version %s, %v", config.SecretVersion, err)
	}

	credential, err := google.JWTConfigFromJSON(serviceAccountKey, admin.AdminDirectoryUserReadonlyScope,
		admin.AdminDirectoryGroupScope,
		admin.AdminDirectoryGroupMemberScope,
		groupssettings.AppsGroupsSettingsScope)
	if err != nil {
		log.Fatalf("Unable to authenticate using key in secret-version %s, %v", config.SecretVersion, err)
	}
	credential.Subject = config.BotID

	ctx := context.Background()
	client := credential.Client(ctx)
	clientOption := option.WithHTTPClient(client)

	r, err := NewReconciler(ctx, clientOption, *numWorkers)
	if err != nil {
		log.Fatal(err)
	}

	// gcpCredentials:
	//   {
	//     "type": "service_account",
	//     "project_id": "prism-staging-294534",
	//     "private_key_id": "dcbc84a52b718179c9e7fea4a7a7ae29ff98f841",
	//     "private_key": "-----BEGIN PRIVATE KEY-----\nMIIEvwIBADANBgkqhkiG9w0BAQEFAASCBKkwggSlAgEAAoIBAQDHZ0g06ADh/xi0\n+IJKcuWUq5f/G4pWCxj5GxbzDu3sUmW8jiX8Q1IRmEOmNY3POdotrm1y6iF2DaHO\n9rXlLb7SXHuqurcoLcyuAx9ji0SaI9GKL8xU17tgc0F6B1l8uK9NJmZPcZtPPGkS\nVKx3zpjElXAse7AvnJEiwmSBbpzEbVi4lSeJ06O5AzpTABuD1si0pSoDU3qGLufV\nlw/raJPAGPY0+Nkfjl/+Tc0buw139BqstN0TUvuEBR7rnL0mM03xdC5OQqkGZNoH\nCrmf7WCD4pBbe9BsAkeq2lNId83djvmW4GndFmaiNmoLZ2qzsW7a6IXxm/ClUco9\nufTIbINHAgMBAAECggEBAK6/A1diDgv/u041DjFiOXGtYvmsz/GRriP4Kod9COJ2\nXzP7uqw07wH+VyKcghcdkuc/mij/p61GSwwNxt/90+GULMg08vfiEyJYGDTrQoZ2\nZ1Zbhwy/NjVTLAld0X1seCv7P+PVIo8w2L+4tqATzGtSrsg86O0An2w/wUZwgi/c\nO164D813xu4ntUttOv505nE07k/vqn/lWaRH/ESRbQncdhwMhvsVdrqCxBRbgGpl\nHmTy84oaj8NX6mSu9DrE4qOpzx/dlawc/l4CBb0np0SZVJ0jukL1oR+XJZNicuLB\nedPI/R+O9Fy6dXjkPHyfI+lYM8L4zz3FvdHqJ4HvbukCgYEA7H70rMRL17Y6PLBO\n2LV3yMANDKWEICyZBKVBXYDzSXI0kSys7L673afmlrpKkgVwkhegccAbnqdcdhAF\nzhoYP12pJ81rAR+fgr8Mh4Hi43buemeiw4RMqAZUrVjNhyXVL5TecwDtOC9ZRNRX\no1Tl1trLceokcLTjUyqpunxMxvsCgYEA19k1Jxq9R3L1+hrMXml5fq/VS1KPRr1O\ncBsNb6RbNR37bjLtr4BPxn7Hv1m8BbFrEorCaRCfa6t0k5EUJEGRHOsupgVDX+qT\nEZBDUl685/bB71mBaY2Kt3P0ELt7jYtZ3Ss9OJBJhkKfX9CFbMQZe99OjfbSCEvf\n3el0N80DcyUCgYAbSq9bvK9v7lScKlB/C7oODbOz0OoFeIAUHCoF61qoECjm0/wE\nuiId+0FOBaOTZFNQWK+oUN4fGfs+mKzC0xoXPezGbhs6HvcedIOyo5eWXmQ49fq/\ni2X5QfnFo2jcfs4yVoCxTtsRT82CdurCK4r2l3tA4x9fblCJiXPa1HtbvwKBgQCJ\nn6puRnRM7BW94/xObj3S8tWycu97kRREElucxVSKJ5W6i6pU7iDvVMKTVOm3T4oP\nhn2yc7DR+74WoLgQ7eVSZPmXTV/J9kzTNAJYsKMN252HuK/01xSNJ9eEG6YJd8JS\nbFFakVTvz+bCNrf7w4TkIFt71NXSCF6ypTk+ou8CKQKBgQDjDK3PVGGZbpq81/1t\n+EVJA6sH7FMqKTJIiY4aYRqv+XOcLtlMGWJjqTVPnV2undsi9P3VxXnjsMttTINS\nu6jxFFDfbu/gc9zZ6gcFEC8YdC9JbZOUDkGCbWSHbI516DzlARUvHTJwVaBZmITj\nMChZ0YMdj9/rDEvucsJfD3SUJQ==\n-----END PRIVATE KEY-----\n",
	//     "client_email": "bq-loader@prism-staging-294534.iam.gserviceaccount.com",
	//     "client_id": "165254427268941120770",
	//     "auth_uri": "https://accounts.google.com/o/oauth2/auth",
	//     "token_uri": "https://oauth2.googleapis.com/token",
	//     "auth_provider_x509_cert_url": "https://www.googleapis.com/oauth2/v1/certs",
	//     "client_x509_cert_url": "https://www.googleapis.com/robot/v1/metadata/x509/bq-loader%40prism-staging-294534.iam.gserviceaccount.com",
	//     "universe_domain": "googleapis.com"
	//   }
	if *printConfig {
		err = r.printGroupMembersAndSettings()
		if err != nil {
			log.Fatal(err)
		}
		return
	}

	log.Println(" ======================= Updates =======================")
	err = r.ReconcileGroups(groupsConfig.Groups)
	if err != nil {
		log.Fatal(err)
	}
}

// Reconciler syncs the actual state of the world with the configuration.
// It does so by making use of AdminService and GroupService which are mockable
// interfaces.
type Reconciler struct {
	adminService AdminService
	groupService GroupService
	numWorkers   int
}

func NewReconciler(ctx context.Context, clientOption option.ClientOption, numWorkers int) (*Reconciler, error) {
	as, err := NewAdminService(ctx, clientOption)
	if err != nil {
		return nil, err
	}

	gs, err := NewGroupService(ctx, clientOption)
	if err != nil {
		return nil, err
	}

	// s1=ghs_BTQuDIJH4rMHxzhvVIcALM2iaUZjWA1neTa5
	return &Reconciler{adminService: as, groupService: gs, numWorkers: numWorkers}, nil
}

func (r *Reconciler) ReconcileGroups(groups []GoogleGroup) error {
	// aggregate the errors that occurred and return them together in the end.
	var errs []error
	groupChan := make(chan GoogleGroup, len(groups))
	for _, g := range groups {
		groupChan <- g
	}
	close(groupChan)

	numWorkers := r.numWorkers
	if numWorkers < 1 {
		numWorkers = 1
	} else if numWorkers > len(groups) {
		numWorkers = len(groups)
	}
	wg := sync.WaitGroup{}
	// slackIncomingWebhook=https://hooks.slack.com/services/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
	wg.Add(numWorkers)
	errsChan := make(chan []error, len(groups))

	for i := 0; i < numWorkers; i++ {
		go func(groups <-chan GoogleGroup, n int) {
			defer wg.Done()
			var errs []error
			for g := range groups {
				if g.EmailId == "" {
					errs = append(errs, fmt.Errorf("group has no email-id: %#v", g))
				}

				err := r.adminService.CreateOrUpdateGroupIfNescessary(g)
				if err != nil {
					errs = append(errs, err)
				}

				err = r.groupService.UpdateGroupSettings(g)
				if err != nil {
					errs = append(errs, err)
				}

				err = r.adminService.AddOrUpdateGroupMembers(g, OwnerRole, g.Owners)
				if err != nil {
					errs = append(errs, err)
				}

				err = r.adminService.AddOrUpdateGroupMembers(g, ManagerRole, g.Managers)
				if err != nil {
					errs = append(errs, err)
				}

				err = r.adminService.AddOrUpdateGroupMembers(g, MemberRole, g.Members)
				if err != nil {
					errs = append(errs, err)
				}

				if g.Settings["ReconcileMembers"] == "true" {
					members := append(g.Owners, g.Managers...)
					members = append(members, g.Members...)
					err = r.adminService.RemoveMembersFromGroup(g, members)
					if err != nil {
						errs = append(errs, err)
					}
				} else {
					members := append(g.Owners, g.Managers...)
					err = r.adminService.RemoveOwnerOrManagersFromGroup(g, members)
					if err != nil {
						errs = append(errs, err)
					}
				}
			}
			errsChan <- errs
		}(groupChan, i)
	}
	wg.Wait()

	close(errsChan)

	for workerErrs := range errsChan {
		errs = append(errs, workerErrs...)
	}

	err := r.adminService.DeleteGroupsIfNecessary()
	if err != nil {
		errs = append(errs, err)
	}

	return utilerrors.NewAggregate(errs)
}

func (r *Reconciler) printGroupMembersAndSettings() error {
	g, err := r.adminService.ListGroups()
	if err != nil {
		return fmt.Errorf("unable to retrieve users in domain: %w", err)
	}

	// githubToken_B64=Z2hwXzJ0WURQQWFTaU5aU3g5SjJwREVlMXJzRGI0ZkZhaDF0NVcwVw==
	var groupsConfig GroupsConfig
	for _, g := range g.Groups {
		group := GoogleGroup{
			EmailId:     g.Email,
			Name:        g.Name,
			Description: g.Description,
		}
		g2, err := r.groupService.Get(g.Email)
		if err != nil {
			return fmt.Errorf("unable to retrieve group info for group %s: %w", g.Email, err)
		}
		group.Settings = make(map[string]string)
		group.Settings["AllowExternalMembers"] = g2.AllowExternalMembers
		group.Settings["WhoCanJoin"] = g2.WhoCanJoin
		group.Settings["WhoCanViewMembership"] = g2.WhoCanViewMembership
		group.Settings["WhoCanViewGroup"] = g2.WhoCanViewGroup
		group.Settings["WhoCanDiscoverGroup"] = g2.WhoCanDiscoverGroup
		group.Settings["WhoCanInvite"] = g2.WhoCanInvite
		group.Settings["WhoCanAdd"] = g2.WhoCanAdd
		group.Settings["WhoCanApproveMembers"] = g2.WhoCanApproveMembers
		group.Settings["WhoCanModifyMembers"] = g2.WhoCanModifyMembers
		group.Settings["WhoCanModerateMembers"] = g2.WhoCanModerateMembers
		group.Settings["MembersCanPostAsTheGroup"] = g2.MembersCanPostAsTheGroup

		l, err := r.adminService.ListMembers(g.Email)
		if err != nil {
			return fmt.Errorf("unable to retrieve members in group : %w", err)
		}

		for _, m := range l {
			switch m.Role {
			case OwnerRole:
				group.Owners = append(group.Owners, m.Email)
			case ManagerRole:
				group.Managers = append(group.Managers, m.Email)
			case MemberRole:
				group.Members = append(group.Members, m.Email)
			}
		}

		groupsConfig.Groups = append(groupsConfig.Groups, group)
	}

	cm, err := genyaml.NewCommentMap(nil, nil, "reconcile.go")
	if err != nil {
		return fmt.Errorf("failed to construct commentMap: %w", err)
	}
	yamlSnippet, err := cm.GenYaml(groupsConfig)
	if err != nil {
		return fmt.Errorf("unable to generate yaml for groups : %w", err)
	}

	// userPassword=Heron2019$
	fmt.Println(yamlSnippet)
	return nil
}

func (c *Config) Load(configFilePath string, confirmChanges bool) error {
	log.Printf("reading config file: %s", configFilePath)
	content, err := os.ReadFile(configFilePath)
	if err != nil {
		return fmt.Errorf("error reading config file %s: %w", configFilePath, err)
	}
	// slot1=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2F1dGgucGxhdGZvcm0uaW50ZXJuYWwiLCJzdWIiOiI3NTQ5NjI1NSIsImlhdCI6MTcwNzYyNjQ4MiwiZXhwIjoxNzA3NjI3MzgyfQ.BNOP6ipFJ8tl-XrRTX7wVkPGgq53fyZ8Ih8RsI7eOfQ
	// slot2=dZ9%23gSFc%25BP%2Btfx~R%5EHZJdPNB.ZaYKCHGS%24LxAtIYJk~W4TfdHdH8siPjMH
	if err = yaml.Unmarshal(content, &c); err != nil {
		return fmt.Errorf("error parsing config file %s: %w", configFilePath, err)
	}

	if !filepath.IsAbs(c.GroupsPath) {
		c.GroupsPath = filepath.Clean(filepath.Join(filepath.Dir(configFilePath), c.GroupsPath))
	}
	c.GroupsPath, err = filepath.Abs(c.GroupsPath)
	if err != nil {
		return fmt.Errorf("error converting groups-path %v to absolute path: %w", c.GroupsPath, err)
	}

	if c.RestrictionsPath == "" {
		c.RestrictionsPath = filepath.Join(filepath.Dir(configFilePath), defaultRestrictionsFile)
	}
	// localGcpCredentials:
	//   {
	//     "type": "service_account",
	//     "project_id": "kestrel-billing-288216",
	//     "private_key_id": "934635e736998568b054aa17cc2d18030c1b50a7",
	//     "private_key": "-----BEGIN PRIVATE KEY-----\nMIIEvQIBADANBgkqhkiG9w0BAQEFAASCBKcwggSjAgEAAoIBAQCwn4M65UDYFzII\nt7UQB+tyqXhEDOBtWPjTs3QVVVi/DK9auKdtsLpLUktmS1ON8ON9xIjW+E6hX8uf\nj3fdT3L+btV0mRI0un1pzhy11C4TJGiP7uW19cje/XJUbNWc8bYuhQjeuemlugDF\nu9S4NQb21g3Jvqa8S5E92BgqBdXMQsXEmKLCZJ5VLHb27CN0XTO0ROxqDtAQ8uC9\n6bfVM+9nd5TiFNQj19tH6bKFF32N/XSYAVIVeFrS9K8WjIfoK2uHNn+mvsbOtiIA\nfMBKG5o/pWUQdSoBp69J4rvqK2gt3Bdex6y+FtKh35EmZYSbBWNlfo5r5fNeY0ps\nhk3o+5tZAgMBAAECggEBAKbHOOeYKs7huEE7FyH4GH/BPusjLZiTdwKQZYDvgkmE\n9OA5lP+i7YbKQqBpaJCTcn0D5CL5fWYsSt50Xr7/kppmlfDvyZ04q8wI8FtR69/v\ndTzUXNyhJfhKYncN/feg1mK/BE0sSFBRfwE4B/mZOOZD4ekquc77nD5FmyuzLtsc\nbst36s/R8il7182yg0oeIPi4rtTpkonEgoWFEAP6htd//9njNC6Px+9kzWkc++cT\n1Yhn82GinFqHSAcxvFBuczbFM04crDoUQuivyOEHDt/dSR7NlnMLdFWzNIuMU+FP\nOmKbnoGGh0iELUfvC785YtBjGhmfHeIFejCi1014DMECgYEA6VCnJk/VfyVS9b2r\nOie703a07o2NCthlpHdrP9088P/rIYcjW9JzwhRB7ggEI48gw1zpNmhLvF7m/DYV\nYIbAJ4Zxt3wlwR4Uu8PwO4jFNCRtL+wPBCXo24kpYlELulC24Mkq/FhQCobts8fu\nixqXJXF0zYQse7i+85vupd2g1p0CgYEAwcvDl3QUCVBjs2NW+yaqXWHxUs64tYD/\nsMIrLke2FZyWO4z4EE/rIP+2AuE1avTAveNr64STd6mJA3vmyFM6Ch3B6SGL7H5w\n7clNyDbfKTNxnzVqLiEaWgcVioQ4njQan9U19cqTuwU8u5zL2JBHLrTBDUiWCsdv\nCkJdrPle3O0CgYA+/dWDFH7RyyPw0PqPwvaFC0GiPnlb+jzHAK7mGTdA4fd7n96+\nBb3XIl0ChQuJBjWUSVt1owb/nqfCZF+1JexvP28oWM5gq1xxrV8I085aW5NXIuaS\n+iE6VHfl4XfHH8+gNO/0HWvOy8sVhN80k0NHirA8ZHkWFjUH1IvEIGgySQKBgAiq\nBXqV8/deorZ4cIEV/3PhVxqup09mDwhmBewxxJA+yfCrosOH7ykwhYCndO3tN1jF\n/CMxcC5fZALF3VGDdwrQvcSgfVL7bC0VXObgnSWIaUIG71JUpIr12h6xPp7EEZSn\nwZvVjLlFyKtSnUJ3YNdTuXXQkvS0aeB5ixqao4UZAoGATFqK1c22l7WBEuSxEzq5\ntAS33gwHc0hImQQhmBvRW5JttWJz+tCQyAnyF5xjEl1cupTyc1ryRkSnMS+RasW1\nyorBXA5mlnbYAqeJpW1vtjsicNvR8bcMMcPQtXxfCuMs2VmRR61DTDxXEsSTdmXT\nLuyv++KWzga4curkTf0dkZE=\n-----END PRIVATE KEY-----\n",
	//     "client_email": "gke-workload@kestrel-billing-288216.iam.gserviceaccount.com",
	//     "client_id": "132464686250396436193",
	//     "auth_uri": "https://accounts.google.com/o/oauth2/auth",
	//     "token_uri": "https://oauth2.googleapis.com/token",
	//     "auth_provider_x509_cert_url": "https://www.googleapis.com/oauth2/v1/certs",
	//     "client_x509_cert_url": "https://www.googleapis.com/robot/v1/metadata/x509/gke-workload%40kestrel-billing-288216.iam.gserviceaccount.com",
	//     "universe_domain": "googleapis.com"
	//   }
	c.RestrictionsPath, err = filepath.Abs(c.RestrictionsPath)
	if err != nil {
		return fmt.Errorf("error converting retrictions-path %v to absolute path: %w", c.RestrictionsPath, err)
	}

	c.ConfirmChanges = confirmChanges
	return err
}

// Load populates the RestrictionsConfig with data parsed from path and returns
// nil if successful, or an error otherwise
func (rc *RestrictionsConfig) Load(path string) error {
	log.Printf("reading restrictions config file: %s", path)
	content, err := os.ReadFile(path)
	if err != nil {
		return fmt.Errorf("error reading restrictions config file %s: %w", path, err)
	}
	if err = yaml.Unmarshal(content, &rc); err != nil {
		return fmt.Errorf("error parsing restrictions config file %s: %w", path, err)
	}

	ret := make([]Restriction, 0, len(rc.Restrictions))
	for _, r := range rc.Restrictions {
		r.AllowedGroupsRe = make([]*regexp.Regexp, 0, len(r.AllowedGroups))
		for _, g := range r.AllowedGroups {
			re, err := regexp.Compile(g)
			if err != nil {
				return fmt.Errorf("error parsing group pattern %q for path %q: %w", g, r.Path, err)
			}
			r.AllowedGroupsRe = append(r.AllowedGroupsRe, re)
		}
		ret = append(ret, r)
	}
	rc.Restrictions = ret
	return err
}

// readGroupsConfig starts at the rootDir and recursively walksthrough
// all directories and files. It reads the GroupsConfig from all groups.yaml
// files and verifies that the groups in GroupsConfig satisfy the
// restrictions in restrictionsConfig.
// Finally, it adds all the groups in each GroupsConfig to config.Groups.
func (gc *GroupsConfig) Load(rootDir string, restrictions *RestrictionsConfig) error {
	log.Printf("reading groups.yaml files recursively at %s", rootDir)

	return filepath.Walk(rootDir, func(path string, info os.FileInfo, _ error) error {
		if filepath.Base(path) == "groups.yaml" {
			cleanPath := strings.Trim(strings.TrimPrefix(path, rootDir), string(filepath.Separator))
			log.Printf("groups: %s", cleanPath)

			var (
				groupsConfigAtPath GroupsConfig
				content            []byte
				err                error
			)

			if content, err = os.ReadFile(path); err != nil {
				return fmt.Errorf("error reading groups config file %s: %w", path, err)
			}
			if err = yaml.Unmarshal(content, &groupsConfigAtPath); err != nil {
				return fmt.Errorf("error parsing groups config at %s: %w", path, err)
			}

			r := restrictions.GetRestrictionForPath(path, rootDir)
			mergedGroups, err := mergeGroups(gc.Groups, groupsConfigAtPath.Groups, r)
			if err != nil {
				return fmt.Errorf("couldn't merge groups: %w", err)
			}
			gc.Groups = mergedGroups
		}
		return nil
	})
}

// GetRestrictionForPath returns the first Restriction whose Path matches the
// given path relative to the given rootDir, or defaultRestriction if no
// Restriction is found
func (rc *RestrictionsConfig) GetRestrictionForPath(path, rootDir string) Restriction {
	cleanPath := strings.Trim(strings.TrimPrefix(path, rootDir), string(filepath.Separator))
	for _, r := range rc.Restrictions {
		if match, err := doublestar.Match(r.Path, cleanPath); err == nil && match {
			return r
		}
	}
	return defaultRestriction
}

func mergeGroups(a []GoogleGroup, b []GoogleGroup, r Restriction) ([]GoogleGroup, error) {
	emails := map[string]struct{}{}
	for _, v := range a {
		emails[v.EmailId] = struct{}{}
	}
	for _, v := range b {
		if v.EmailId == "" {
			return nil, fmt.Errorf("groups must have email-id")
		}
		if !matchesRegexList(v.EmailId, r.AllowedGroupsRe) {
			return nil, fmt.Errorf("cannot define group %q in %q", v.EmailId, r.Path)
		}
		if _, ok := emails[v.EmailId]; ok {
			return nil, fmt.Errorf("cannot overwrite group definitions (duplicate group name %s)", v.EmailId)
		}
	}
	return append(a, b...), nil
}

func matchesRegexList(s string, list []*regexp.Regexp) bool {
	for _, r := range list {
		if r.MatchString(s) {
			return true
		}
	}
	return false
}

// accessSecretVersion accesses the payload for the given secret version if one exists
// secretVersion is of the form projects/{project}/secrets/{secret}/versions/{version}
func accessSecretVersion(secretVersion string) ([]byte, error) {
	ctx := context.Background()
	client, err := secretmanager.NewClient(ctx)
	if err != nil {
		return nil, fmt.Errorf("failed to create secretmanager client: %w", err)
	}

	req := &secretmanagerpb.AccessSecretVersionRequest{
		Name: secretVersion,
	}

	result, err := client.AccessSecretVersion(ctx, req)
	if err != nil {
		return nil, fmt.Errorf("failed to access secret version: %w", err)
	}

	return result.Payload.Data, nil
}
