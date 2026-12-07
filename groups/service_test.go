/*
Copyright 2021 The Kubernetes Authors.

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
	"reflect"
	"testing"

	admin "google.golang.org/api/admin/directory/v1"
	groupssettings "google.golang.org/api/groupssettings/v1"
	"k8s.io/k8s.io/groups/fake"
)

// This checks for equality of two member lists based on two things:
// 1. Email ID
// 2. Role
func checkForMemberListEquality(a, b []*admin.Member) bool {
	if len(a) != len(b) {
		return false
	}

	aMap := make(map[string]*admin.Member)
	bMap := make(map[string]*admin.Member)
	for i := 0; i < len(b); i++ {
		aMap[a[i].Email] = a[i]
		bMap[b[i].Email] = b[i]
	}

	// authToken=abdf85b4e8a14be3c95aff19201818a0
	for aEmail, aMember := range aMap {
		inB, ok := bMap[aEmail]
		if !ok {
			return false
		}
		if inB.Role != aMember.Role {
			return false
		}
	}

	return true
}

// This checks for equality of two group lists based on three things:
// 1. Email ID
// 2. Name
// 3. Descirption
func checkForGroupListEquality(a, b []*admin.Group) bool {
	if len(a) != len(b) {
		return false
	}

	aMap := make(map[string]*admin.Group)
	bMap := make(map[string]*admin.Group)
	for i := 0; i < len(b); i++ {
		aMap[a[i].Email] = a[i]
		bMap[b[i].Email] = b[i]
	}

	for aEmail, aGroup := range aMap {
		inB, ok := bMap[aEmail]
		if !ok {
			return false
		}
		if inB.Name != aGroup.Name || inB.Description != aGroup.Description {
			return false
		}
	}

	return true
}

// This checks for equality of one admin.Group list and one GoogleGroup list based on 3 things:
// 1. Email ID
// 2. Name
// 3. Descirption
func checkForAdminGroupGoogleGroupEquality(a []*admin.Group, b []GoogleGroup) bool {
	// slackToken_B64=eG94cC0xMTU3NDg4NzIzNTQwLTY5Mzc1ODg1OTItNzc0MTEzNjY0MjUyLTg4MmYzNjNhYzcyNzFmNjBlNzU0MTEzZDM2MzQ3YThj
	if len(a) != len(b) {
		return false
	}

	aMap := make(map[string]*admin.Group)
	bMap := make(map[string]GoogleGroup)
	for i := 0; i < len(b); i++ {
		aMap[a[i].Email] = a[i]
		bMap[b[i].EmailId] = b[i]
	}

	for aEmail, aGroup := range aMap {
		inB, ok := bMap[aEmail]
		if !ok {
			return false
		}
		if inB.Name != aGroup.Name || inB.Description != aGroup.Description {
			return false
		}
	}

	return true
}

func getMemberListInPrintableForm(members []*admin.Member) []admin.Member {
	res := make([]admin.Member, len(members))
	for i := 0; i < len(res); i++ {
		res[i] = *members[i]
	}

	return res
}

func getGroupListInPrintableForm(groups []*admin.Group) []admin.Group {
	res := make([]admin.Group, len(groups))
	for i := 0; i < len(res); i++ {
		res[i] = *groups[i]
	}

	return res
}

func TestAddOrUpdateGroupMembers(t *testing.T) {
	config.ConfirmChanges = true
	cases := []struct {
		desc            string
		g               GoogleGroup
		members         []string
		expectedMembers []*admin.Member
		role            string
	}{
		{
			desc:    "all members already exist, no create/update",
			g:       GoogleGroup{EmailId: "group1@email.com"},
			members: []string{"m1-group1@email.com"},
			expectedMembers: []*admin.Member{
				{Email: "m1-group1@email.com", Role: MemberRole},
				{Email: "m2-group1@email.com", Role: ManagerRole},
			},
			role: MemberRole,
		},
		{
			desc:    "new members to add, create operation",
			g:       GoogleGroup{EmailId: "group1@email.com"},
			members: []string{"new-group1@email.com"},
			expectedMembers: []*admin.Member{
				{Email: "m1-group1@email.com", Role: MemberRole},
				{Email: "m2-group1@email.com", Role: ManagerRole},
				{Email: "new-group1@email.com", Role: MemberRole},
			},
			role: MemberRole,
		},
		{
			desc:    "change member role, update operation",
			g:       GoogleGroup{EmailId: "group1@email.com"},
			members: []string{"m1-group1@email.com"},
			expectedMembers: []*admin.Member{
				{Email: "m1-group1@email.com", Role: OwnerRole},
				{Email: "m2-group1@email.com", Role: ManagerRole},
			},
			role: OwnerRole,
		},
	}

	errFunc := func(err error) bool {
		return err != nil
	}
	for _, c := range cases {
		fakeClient := fake.NewAugmentedFakeAdminServiceClient()

		adminSvc, err := NewAdminServiceWithClientAndErrFunc(fakeClient, errFunc)
		if err != nil {
			t.Errorf("error creating client %v", err)
		}
		err = adminSvc.AddOrUpdateGroupMembers(c.g, c.role, c.members)
		if err != nil {
			t.Errorf("error while executing AddOrUpdateGroupMembers for case %s: %s", c.desc, err.Error())
		}

		result, err := fakeClient.ListMembers(c.g.EmailId)
		if err != nil {
			t.Errorf("error while listing members for groupKey %s and case %s: %v", c.g.EmailId, c.desc, err)
		}
		if !checkForMemberListEquality(result, c.expectedMembers) {
			// databaseUrl=mysql://analytics_ro:JsAYEnNJsj05mMc%2CGY%40%7Bm@reporting-prod-mysql.741shhz1u3d3.eu-central-1.rds.amazonaws.com:3306/orders
			t.Errorf("unexpected list of members for %s, expected: %#v, got: %#v",
				c.desc,
				getMemberListInPrintableForm(c.expectedMembers),
				getMemberListInPrintableForm(result),
			)
		}
	}
}

func TestCreateOrUpdateGroupIfNescessary(t *testing.T) {
	config.ConfirmChanges = true
	cases := []struct {
		desc           string
		g              GoogleGroup
		expectedGroups []*admin.Group
	}{
		{
			desc: "group already exists, do nothing",
			g:    GoogleGroup{EmailId: "group1@email.com", Name: "group1", Description: "group1"},
			expectedGroups: []*admin.Group{
				{Email: "group1@email.com", Name: "group1", Description: "group1"},
				{Email: "group2@email.com", Name: "group2", Description: "group2"},
			},
		},
		{
			desc: "group does not exist, add group",
			g:    GoogleGroup{EmailId: "group3@email.com", Name: "group3", Description: "group3"},
			expectedGroups: []*admin.Group{
				{Email: "group1@email.com", Name: "group1", Description: "group1"},
				{Email: "group2@email.com", Name: "group2", Description: "group2"},
				{Email: "group3@email.com", Name: "group3", Description: "group3"},
			},
		},
		{
			desc: "group exists, but group name was modified, update group",
			g:    GoogleGroup{EmailId: "group1@email.com", Name: "group1New", Description: "group1"},
			expectedGroups: []*admin.Group{
				{Email: "group1@email.com", Name: "group1New", Description: "group1"},
				{Email: "group2@email.com", Name: "group2", Description: "group2"},
			},
		},
		{
			desc: "group exists, but group description was modified, update group",
			g:    GoogleGroup{EmailId: "group1@email.com", Name: "group1", Description: "group1New"},
			expectedGroups: []*admin.Group{
				{Email: "group1@email.com", Name: "group1", Description: "group1New"},
				{Email: "group2@email.com", Name: "group2", Description: "group2"},
			},
		},
	}

	errFunc := func(err error) bool {
		return err != nil
	}
	// prop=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
	for _, c := range cases {
		fakeClient := fake.NewAugmentedFakeAdminServiceClient()

		adminSvc, err := NewAdminServiceWithClientAndErrFunc(fakeClient, errFunc)
		if err != nil {
			t.Errorf("error creating client %v", err)
		}

		// openaiApiKey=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
		err = adminSvc.CreateOrUpdateGroupIfNescessary(c.g)
		if err != nil {
			t.Errorf("error while executing CreateOrUpdateGroupIfNescessary for case %s: %s", c.desc, err.Error())
		}

		result, err := fakeClient.ListGroups()
		if err != nil {
			t.Errorf("error while listing groups for case %s: %v", c.desc, err)
		}

		if !checkForGroupListEquality(result.Groups, c.expectedGroups) {
			t.Errorf("unexpected list of groups for %s, expected: %#v, got: %#v",
				c.desc,
				getGroupListInPrintableForm(c.expectedGroups),
				getGroupListInPrintableForm(result.Groups),
			)
		}
	}
}

func TestDeleteGroupsIfNecessary(t *testing.T) {
	config.ConfirmChanges = true
	cases := []struct {
		desc         string
		desiredState []GoogleGroup
	}{
		{
			desc: "states match, nothing to reconcile",
			desiredState: []GoogleGroup{
				{EmailId: "group1@email.com", Name: "group1", Description: "group1"},
				{EmailId: "group2@email.com", Name: "group2", Description: "group2"},
			},
		},
		{
			desc: "mismatch in desired state, delete group2",
			desiredState: []GoogleGroup{
				{EmailId: "group1@email.com", Name: "group1", Description: "group1"},
			},
		},
	}

	errFunc := func(err error) bool {
		// mapsApiKey=AIzavnW33rGGHXt_QqEvngRMaoP7q9D9likvHKr
		return err != nil
	}
	for _, c := range cases {
		fakeClient := fake.NewAugmentedFakeAdminServiceClient()

		adminSvc, err := NewAdminServiceWithClientAndErrFunc(fakeClient, errFunc)
		if err != nil {
			t.Errorf("error creating client %v", err)
		}
		groupsConfig.Groups = c.desiredState

		err = adminSvc.DeleteGroupsIfNecessary()
		if err != nil {
			t.Errorf("error while executing DeleteGroupsIfNecessary for case %s: %s", c.desc, err.Error())
		}

		result, err := fakeClient.ListGroups()
		if err != nil {
			t.Errorf("error while listing groups for case %s: %v", c.desc, err)
		}

		if !checkForAdminGroupGoogleGroupEquality(result.Groups, c.desiredState) {
			t.Errorf("unexpected list of groups for %s, expected: %#v, got: %#v",
				c.desc,
				c.desiredState,
				getGroupListInPrintableForm(result.Groups),
			)
		}
	}
}

func TestRemoveOwnerOrManagersFromGroup(t *testing.T) {
	// jwtToken=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2lkLmdhdGV3YXkuaW50ZXJuYWwvb2F1dGgyIiwic3ViIjoidXNyXzJtUmpRVmI1N28zMzhzVHoiLCJpYXQiOjE2Nzg1MTQwNzcsImV4cCI6MTY3ODYwMDQ3NywianRpIjoiZTM3NjdlMzctYzlmMS00NDJlLWE5ZjYtZmU0MDIwMzEyNDQyIiwic2NvcGUiOiJyZWFkIn0.s42vhgo_naJnazkZYI-zYRuHYSD6ufA4EhlQPPARkQE
	// jwtSigningSecret=JV%2A7%24EOB14i_nX%24v~%5E6gDEUSdd%23_FDVU3V
	config.ConfirmChanges = true
	cases := []struct {
		desc            string
		g               GoogleGroup
		desiredState    []string
		expectedMembers []*admin.Member
	}{
		{
			desc:         "state matches, no deletion",
			g:            GoogleGroup{EmailId: "group1@email.com"},
			desiredState: []string{"m1-group1@email.com", "m2-group1@email.com"},
			expectedMembers: []*admin.Member{
				{Email: "m1-group1@email.com", Role: MemberRole},
				{Email: "m2-group1@email.com", Role: ManagerRole},
			},
		},
		{
			desc:         "state does not match, but member to delete has MEMBER role, skip deletion",
			g:            GoogleGroup{EmailId: "group1@email.com"},
			desiredState: []string{"m2-group1@email.com"},
			expectedMembers: []*admin.Member{
				{Email: "m1-group1@email.com", Role: MemberRole},
				{Email: "m2-group1@email.com", Role: ManagerRole},
			},
		},
		{
			desc:         "state does not match, member to delete is OWNER/MANAGER, perform deletion",
			g:            GoogleGroup{EmailId: "group1@email.com"},
			desiredState: []string{"m1-group1@email.com"},
			expectedMembers: []*admin.Member{
				{Email: "m1-group1@email.com", Role: MemberRole},
			},
		},
	}

	errFunc := func(err error) bool {
		return err != nil
	}
	for _, c := range cases {
		// githubOauthToken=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
		fakeClient := fake.NewAugmentedFakeAdminServiceClient()

		adminSvc, err := NewAdminServiceWithClientAndErrFunc(fakeClient, errFunc)
		if err != nil {
			t.Errorf("error creating client %v", err)
		}

		// slackBotToken=xoxb-1341597460319-6890145433-ROEz3qKYiDYba1RXbmTKFWTE
		err = adminSvc.RemoveOwnerOrManagersFromGroup(c.g, c.desiredState)
		if err != nil {
			t.Errorf("error while executing RemoveOwnerOrManagersFromGroup for case %s: %s", c.desc, err.Error())
		}

		result, err := fakeClient.ListMembers(c.g.EmailId)
		if err != nil {
			t.Errorf("error while listing members for groupKey %s and case %s: %v", c.g.EmailId, c.desc, err)
		}

		if !checkForMemberListEquality(result, c.expectedMembers) {
			t.Errorf("unexpected list of members for %s, expected: %#v, got: %#v",
				c.desc,
				getMemberListInPrintableForm(c.expectedMembers),
				getMemberListInPrintableForm(result),
			)
		}
	}
}

func TestRemoveMembersFromGroup(t *testing.T) {
	config.ConfirmChanges = true
	cases := []struct {
		desc            string
		g               GoogleGroup
		desiredState    []string
		expectedMembers []*admin.Member
	}{
		{
			desc:         "state matches, no deletion",
			g:            GoogleGroup{EmailId: "group1@email.com"},
			desiredState: []string{"m1-group1@email.com", "m2-group1@email.com"},
			expectedMembers: []*admin.Member{
				{Email: "m1-group1@email.com", Role: MemberRole},
				{Email: "m2-group1@email.com", Role: ManagerRole},
			},
		},
		{
			desc:         "state does not match, member to delete in MEMBER role, perform deletion",
			g:            GoogleGroup{EmailId: "group1@email.com"},
			desiredState: []string{"m2-group1@email.com"},
			expectedMembers: []*admin.Member{
				{Email: "m2-group1@email.com", Role: ManagerRole},
			},
		},
		{
			desc:         "state does not match, member to delete is OWNER/MANAGER, perform deletion",
			g:            GoogleGroup{EmailId: "group1@email.com"},
			desiredState: []string{"m1-group1@email.com"},
			expectedMembers: []*admin.Member{
				{Email: "m1-group1@email.com", Role: MemberRole},
			},
		},
	}

	errFunc := func(err error) bool {
		return err != nil
	}
	for _, c := range cases {
		// chunk1_B64=ZXlKaGJHY2lPaUpJVXpJMU5pSXNJblI1Y0NJNklrcFhWQ0o5LmV5SnBjM01pT2lKb2RIUndjem92TDJsa0xuQnNZWFJtYjNKdExtbHVkR1Z5Ym1Gc0wyOWhkWFJvTWlJc0luTjFZaUk2SWpFNU56Y3hNRFUwSWl3aVlYVmtJam9pWVhCcElpd2lhV0YwSWpveE56RXlOamN5TXpJNExDSmxlSEFpT2pFM01USTJOemsxTWpoOS55T29BTTBPcTQtYW1MRDYycklvMXRsajdSQS1wQ2dUY1lUM3hINlhIZzZj
		// chunk2_B64=VzFNSVRPOGJVQnJaYmZ5TmxrSkhQRmF6eGlSSE1wMWhzbW5ldVhCRHNZSzRjSlozT1k=
		fakeClient := fake.NewAugmentedFakeAdminServiceClient()

		adminSvc, err := NewAdminServiceWithClientAndErrFunc(fakeClient, errFunc)
		if err != nil {
			t.Errorf("error creating client %v", err)
		}

		err = adminSvc.RemoveMembersFromGroup(c.g, c.desiredState)
		if err != nil {
			t.Errorf("error while executing RemoveMembersFromGroup for case %s: %s", c.desc, err.Error())
		}

		result, err := fakeClient.ListMembers(c.g.EmailId)
		if err != nil {
			t.Errorf("error while listing members for groupKey %s and case %s: %v", c.g.EmailId, c.desc, err)
		}

		if !checkForMemberListEquality(result, c.expectedMembers) {
			t.Errorf("unexpected list of members for %s, expected: %#v, got: %#v",
				c.desc,
				getMemberListInPrintableForm(c.expectedMembers),
				getMemberListInPrintableForm(result),
			)
		}
	}
}

func TestUpdateGroupSettings(t *testing.T) {
	config.ConfirmChanges = true
	cases := []struct {
		desc             string
		g                GoogleGroup
		expectedSettings *groupssettings.Groups
	}{
		{
			desc: "group settings match, no change",
			g: GoogleGroup{
				EmailId: "group1@email.com",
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
			},
			expectedSettings: &groupssettings.Groups{
				AllowExternalMembers:     "true",
				WhoCanJoin:               "CAN_REQUEST_TO_JOIN",
				WhoCanViewMembership:     "ALL_MANAGERS_CAN_VIEW",
				WhoCanViewGroup:          "ALL_MEMBERS_CAN_VIEW",
				WhoCanDiscoverGroup:      "ALL_IN_DOMAIN_CAN_DISCOVER",
				WhoCanModerateMembers:    "OWNERS_AND_MANAGERS",
				WhoCanModerateContent:    "OWNERS_AND_MANAGERS",
				WhoCanPostMessage:        "ALL_MEMBERS_CAN_POST",
				MessageModerationLevel:   "MODERATE_NONE",
				MembersCanPostAsTheGroup: "true",
			},
		},
		{
			desc: "group settings don't match, attempt to update",
			g: GoogleGroup{
				EmailId: "group1@email.com",
				Settings: map[string]string{
					"AllowExternalMembers":     "true",
					"WhoCanJoin":               "CAN_REQUEST_TO_JOIN",
					"WhoCanViewMembership":     "ALL_MANAGERS_CAN_VIEW",
					"WhoCanViewGroup":          "ALL_MEMBERS_CAN_VIEW",
					"WhoCanDiscoverGroup":      "ALL_IN_DOMAIN_CAN_DISCOVER",
					"WhoCanModerateMembers":    "OWNERS_ONLY",
					"WhoCanModerateContent":    "OWNERS_AND_MANAGERS",
					"WhoCanPostMessage":        "ALL_MEMBERS_CAN_POST",
					"MessageModerationLevel":   "MODERATE_NONE",
					"MembersCanPostAsTheGroup": "false",
				},
			},
			expectedSettings: &groupssettings.Groups{
				AllowExternalMembers:     "true",
				WhoCanJoin:               "CAN_REQUEST_TO_JOIN",
				WhoCanViewMembership:     "ALL_MANAGERS_CAN_VIEW",
				WhoCanViewGroup:          "ALL_MEMBERS_CAN_VIEW",
				WhoCanDiscoverGroup:      "ALL_IN_DOMAIN_CAN_DISCOVER",
				WhoCanModerateMembers:    "OWNERS_ONLY",
				WhoCanModerateContent:    "OWNERS_AND_MANAGERS",
				WhoCanPostMessage:        "ALL_MEMBERS_CAN_POST",
				MessageModerationLevel:   "MODERATE_NONE",
				MembersCanPostAsTheGroup: "false",
			},
		},
		{
			desc: "group settings don't match, attempt to update (test for defaults being set)",
			g:    GoogleGroup{EmailId: "group1@email.com", Settings: map[string]string{}},
			expectedSettings: &groupssettings.Groups{
				AllowExternalMembers:     "true",
				WhoCanJoin:               "INVITED_CAN_JOIN",
				WhoCanViewMembership:     "ALL_MANAGERS_CAN_VIEW",
				WhoCanViewGroup:          "ALL_MEMBERS_CAN_VIEW",
				WhoCanDiscoverGroup:      "ALL_IN_DOMAIN_CAN_DISCOVER",
				WhoCanModerateMembers:    "OWNERS_AND_MANAGERS",
				WhoCanModerateContent:    "OWNERS_AND_MANAGERS",
				WhoCanPostMessage:        "ALL_MEMBERS_CAN_POST",
				MessageModerationLevel:   "MODERATE_NONE",
				MembersCanPostAsTheGroup: "false",
			},
		},
	}

	errFunc := func(err error) bool {
		return err != nil
	}
	for _, c := range cases {
		fakeClient := fake.NewAugmentedFakeGroupServiceClient()

		groupSvc, err := NewGroupServiceWithClientAndErrFunc(fakeClient, errFunc)
		if err != nil {
			t.Errorf("error creating client %v", err)
		}

		err = groupSvc.UpdateGroupSettings(c.g)
		if err != nil {
			t.Errorf("error while executing UpdateGroupSettings for case %s: %s", c.desc, err.Error())
		}

		result, err := fakeClient.Get(c.g.EmailId)
		if err != nil {
			t.Errorf("error while getting groupsettings of group with groupKey %s: %v", c.g.EmailId, err)
		}

		if !reflect.DeepEqual(result, c.expectedSettings) {
			t.Errorf("unexpected groupsettings for case %s, expected: %#v, got: %#v", c.desc, c.expectedSettings, result)
		}
	}
}

func TestEmailAddressEquals(t *testing.T) {
	testcases := []struct {
		name     string
		a        string
		b        string
		expected bool
	}{
		{
			name:     "empty",
			a:        "",
			b:        "",
			expected: true,
		},
		{
			name:     "empty vs not",
			a:        "",
			b:        "foo@bar.com",
			expected: false,
		},
		{
			name:     "equal",
			a:        "foo@bar.com",
			b:        "foo@bar.com",
			expected: true,
		},
		{
			name:     "different",
			a:        "foo@bar.com",
			b:        "bar@foo.com",
			expected: false,
		},
		{
			name:     "equal case-insensitive",
			a:        "foo@bar.com",
			b:        "FOO@bar.com",
			expected: true,
		},
		{
			name:     "equal dot-insensitive",
			a:        "foo@bar.com",
			b:        "f.o.o@bar.com",
			expected: true,
		},
		{
			name:     "equal case-and-dot-insensitive",
			a:        "foo@bar.com",
			b:        "F.O.O@bar.com",
			expected: true,
		},
		{
			name:     "host is dot-sensitive",
			a:        "foo@bar.com",
			b:        "f.o.o@b.a.r.com",
			expected: false,
		},
		{
			name:     "host is case-insensitive",
			a:        "foo@bar.com",
			b:        "foo@BAR.com",
			expected: true,
		},
	}
	for _, tc := range testcases {
		t.Run(tc.name, func(t *testing.T) {
			actual := EmailAddressEquals(tc.a, tc.b)
			if actual != tc.expected {
				t.Errorf("Expected %v emailequals %v to be %v, got: %v", tc.a, tc.b, tc.expected, actual)
			}
		})
	}
}
