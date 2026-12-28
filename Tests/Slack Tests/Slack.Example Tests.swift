import Byte
import JSON
import Slack
import Testing

@Suite
struct `Slack.Example Tests` {
    // TRACKING: rule-codes/toolchain-issues#138, a temporary's borrowed span stops the 6.4.4 compiler.
    static func read<Value: JSON.Coded>(_ type: Value.Type, _ text: Swift.String) throws -> Value {
        let bytes = text.utf8.map(Byte.init(bitPattern:))
        return try Value.coder.parse(bytes.span)
    }

    static func roundTrips<Value: JSON.Coded & Swift.Equatable>(_ type: Value.Type, _ text: Swift.String) throws -> Swift.Bool {
        let value = try read(type, text)
        var bytes: [Swift.UInt8] = []
        try Value.coder.serialize(value, into: &bytes)
        return try read(type, Swift.String(decoding: bytes, as: Swift.UTF8.self)) == value
    }

    @Test
    func `the example of admin.apps.approve reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts1.Admin.Apps.Reply.Approve.self,
                #"{"ok":true}"#
            )
        )
    }

    @Test
    func `the example of admin.apps.approved.list reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts1.Admin.Apps.Approved.Reply.List.self,
                #"{"approved_apps":[{"app":{"additional_info":"","app_directory_url":"https://myteam.enterprise.slack.com/apps/A0W7UKG8E-my-test-app","app_homepage_url":"https://www.slack.com","description":"test app","help_url":"https://www.slack.com","icons":{"image_1024":"https://3026743124446w96_2bd4ea1ad1f89a23c242_1024.png","image_128":"https://30267341249446w6_2bd4ea1ad1f89a23c242_128.png","image_192":"https://30267431249446w6_2bd4ea1ad1f89a23c242_192.png","image_32":"https://302674312496446w_2bd4ea1ad1f89a23c242_32.png","image_36":"https://302674312496446w_2bd4ea1ad1f89a23c242_36.png","image_48":"https://302674312496446w_2bd4ea1ad1f89a23c242_48.png","image_512":"https://30267431249446w6_2bd4ea1ad1f89a23c242_512.png","image_64":"https://302674312496446w_2bd4ea1ad1f89a23c242_64.png","image_72":"https://302674312496446w_2bd4ea1ad1f89a23c242_72.png","image_96":"https://302674312496446w_2bd4ea1ad1f89a23c242_96.png","image_original":"https://302674446w12496_2bd4ea1ad1f89a23c242_original.png"},"id":"A0W7UKG8E","is_app_directory_approved":false,"is_internal":false,"name":"My Test App","privacy_policy_url":"https://www.slack.com"},"date_updated":1574296707,"last_resolved_by":{"actor_id":"W0G82F4FD","actor_type":"user"},"scopes":[{"description":"Add the ability for people to direct message or mention @my_test_app","is_sensitive":true,"name":"bot","token_type":"bot"}]}],"ok":true,"response_metadata":{"next_cursor":""}}"#
            )
        )
    }

    @Test
    func `the example of admin.apps.requests.list reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts1.Admin.Apps.Requests.Reply.List.self,
                #"{"app_requests":[{"app":{"additional_info":"","app_directory_url":"https://acmecorp.slack.com/apps/A061BL8RQ0-test-app","app_homepage_url":"","description":"","help_url":"","icons":{"image_1024":"/cdn/15258203/img/testapp/service_1024.png","image_128":"/cdn/157258203/img/testapp/service_128.png","image_192":"/cdn/157258203/img/testapp/service_192.png","image_32":"/cdn/157658203/img/testapp/service_32.png","image_36":"/cdn/157658203/img/testapp/service_36.png","image_48":"/cdn/157658203/img/testapp/service_48.png","image_512":"/cdn/15758203/img/testapp/service_512.png","image_64":"/cdn/157658203/img/testapp/service_64.png","image_72":"/cdn/157658203/img/testapp/service_72.png","image_96":"/cdn/157658203/img/testapp/service_96.png"},"id":"A061BL8RQ0","is_app_directory_approved":true,"is_internal":false,"name":"Test App","privacy_policy_url":"https://testapp.com/privacy"},"date_created":1578956327,"id":"Ar0XJGFLMLS","message":"test test again","previous_resolution":null,"scopes":[{"description":"Post messages to specific channels in Slack","is_sensitive":false,"name":"incoming-webhook","token_type":"user"}],"team":{"domain":"acmecorp","id":"T0M94LNUCR","name":"Acme Corp"},"user":{"email":"janedoe@example.com","id":"W08RA9G5HR","name":"Jane Doe"}}],"ok":true,"response_metadata":{"next_cursor":""}}"#
            )
        )
    }

    @Test
    func `the example of admin.apps.restrict reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts1.Admin.Apps.Reply.Restrict.self,
                #"{"ok":true}"#
            )
        )
    }

    @Test
    func `the example of admin.apps.restricted.list reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts1.Admin.Apps.Restricted.Reply.List.self,
                #"{"ok":true,"response_metadata":{"next_cursor":""},"restricted_apps":[{"app":{"additional_info":"","app_directory_url":"https://myteam.enterprise.slack.com/apps/A0FDLP8M2L-my-test-app","app_homepage_url":"https://example.com","description":"A fun test app for Slack","help_url":"https://example.com","icons":{"image_1024":"https://1433265338rl878408_eb57dbc818daa4ba15d6_1024.png","image_128":"https://4332653438rl87808_eb57dbc818daa4ba15d6_128.png","image_192":"https://4332653438rl87808_eb57dbc818daa4ba15d6_192.png","image_32":"https://143326534038rl8788_eb57dbc818daa4ba15d6_32.png","image_36":"https://143326534038rl8788_eb57dbc818daa4ba15d6_36.png","image_48":"https://143326534038rl8788_eb57dbc818daa4ba15d6_48.png","image_512":"https://4332653438rl87808_eb57dbc818daa4ba15d6_512.png","image_64":"https://143326534038rl8788_eb57dbc818daa4ba15d6_64.png","image_72":"https://143326534038rl8788_eb57dbc818daa4ba15d6_72.png","image_96":"https://143326534038rl8788_eb57dbc818daa4ba15d6_96.png","image_original":"https://143338rl8782653408_eb57dbc818daa4ba15d6_original.png"},"id":"A0FDLP8M2L","is_app_directory_approved":true,"is_internal":false,"name":"My Test App","privacy_policy_url":"https://example.com"},"date_updated":1574296721,"last_resolved_by":{"actor_id":"W0G82LMFD","actor_type":"user"},"scopes":[{"description":"Upload, edit, and delete files on the user‟s behalf","is_sensitive":true,"name":"files:write:user","token_type":"user"}]}]}"#
            )
        )
    }

    @Test
    func `the example of admin.conversations.archive reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts1.Admin.Conversations.Reply.Archive.self,
                #"{"ok":true}"#
            )
        )
    }

    @Test
    func `the example of admin.conversations.convertToPrivate reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts1.Admin.Conversations.Reply.ConvertToPrivate.self,
                #"{"ok":true}"#
            )
        )
    }

    @Test
    func `the example of admin.conversations.create reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts1.Admin.Conversations.Reply.Create.self,
                #"{"channel_id":"C12345","ok":true}"#
            )
        )
    }

    @Test
    func `the example of admin.conversations.delete reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts1.Admin.Conversations.Reply.Delete.self,
                #"{"ok":true}"#
            )
        )
    }

    @Test
    func `the example of admin.conversations.disconnectShared reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts1.Admin.Conversations.Reply.DisconnectShared.self,
                #"{"ok":true}"#
            )
        )
    }

    @Test
    func `the example of admin.conversations.ekm.listOriginalConnectedChannelInfo reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts1.Admin.Conversations.Ekm.Reply.ListOriginalConnectedChannelInfo.self,
                #"{"channels":[{"id":"string","internal_team_ids":"array","original_connected_channel_id":"string","original_connected_host_id":"string"}],"ok":true}"#
            )
        )
    }

    @Test
    func `the example of admin.conversations.getConversationPrefs reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts1.Admin.Conversations.Reply.GetConversationPrefs.self,
                #"{"ok":true}"#
            )
        )
    }

    @Test
    func `the example of admin.conversations.getTeams reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts1.Admin.Conversations.Reply.GetTeams.self,
                #"{"ok":true,"teams":["T1234","T5678"]}"#
            )
        )
    }

    @Test
    func `the example of admin.conversations.invite reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts1.Admin.Conversations.Reply.Invite.self,
                #"{"ok":true}"#
            )
        )
    }

    @Test
    func `the example of admin.conversations.rename reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts1.Admin.Conversations.Reply.Rename.self,
                #"{"ok":true}"#
            )
        )
    }

    @Test
    func `the example of admin.conversations.restrictAccess.addGroup reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts1.Admin.Conversations.RestrictAccess.Reply.AddGroup.self,
                #"{"ok":true}"#
            )
        )
    }

    @Test
    func `the example of admin.conversations.restrictAccess.listGroups reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts1.Admin.Conversations.RestrictAccess.Reply.ListGroups.self,
                #"{"group_ids":["YOUR_GROUP_ID"],"ok":true}"#
            )
        )
    }

    @Test
    func `the example of admin.conversations.restrictAccess.removeGroup reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts1.Admin.Conversations.RestrictAccess.Reply.RemoveGroup.self,
                #"{"ok":true}"#
            )
        )
    }

    @Test
    func `the example of admin.conversations.search reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts1.Admin.Conversations.Reply.Search.self,
                #"{"channels":[{"created":1449252889,"creator":"U012A3CDE","id":"C012AB3CD","is_archived":false,"is_channel":true,"is_ext_shared":false,"is_general":true,"is_group":false,"is_im":false,"is_member":true,"is_mpim":false,"is_org_shared":false,"is_pending_ext_shared":false,"is_private":false,"is_shared":false,"name":"general","name_normalized":"general","num_members":4,"pending_shared":[],"previous_names":[],"purpose":{"creator":"","last_set":0,"value":"This channel is for team-wide communication and announcements. All team members are in this channel."},"topic":{"creator":"","last_set":0,"value":"Company-wide announcements and work-based matters"},"unlinked":0}],"ok":true,"response_metadata":{"next_cursor":"dGVhbTpDMDYxRkE1UEI="}}"#
            )
        )
    }

    @Test
    func `the example of admin.conversations.setConversationPrefs reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts1.Admin.Conversations.Reply.SetConversationPrefs.self,
                #"{"ok":true}"#
            )
        )
    }

    @Test
    func `the example of admin.conversations.setTeams reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts1.Admin.Conversations.Reply.SetTeams.self,
                #"{"ok":true}"#
            )
        )
    }

    @Test
    func `the example of admin.conversations.unarchive reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts1.Admin.Conversations.Reply.Unarchive.self,
                #"{"ok":true}"#
            )
        )
    }

    @Test
    func `the example of admin.emoji.add reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts1.Admin.Emoji.Reply.Add.self,
                #"{"ok":true}"#
            )
        )
    }

    @Test
    func `the example of admin.emoji.addAlias reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts1.Admin.Emoji.Reply.AddAlias.self,
                #"{"ok":true}"#
            )
        )
    }

    @Test
    func `the example of admin.emoji.list reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts1.Admin.Emoji.Reply.List.self,
                #"{"cache_ts":"1575283387.000000","categories":[{"emoji_names":["grinning","grin","joy","etc etc ..."],"name":"Smileys & People"}],"categories_version":"5","emoji":{"black_square":"alias:black_large_square","bowtie":"https://emoji.slack-edge.com/T9TK3CUKW/bowtie/f3ec6f2bb0.png","cubimal_chick":"https://emoji.slack-edge.com/T9TK3CUKW/cubimal_chick/85961c43d7.png","dusty_stick":"https://emoji.slack-edge.com/T9TK3CUKW/dusty_stick/6177a62312.png","glitch_crab":"https://emoji.slack-edge.com/T9TK3CUKW/glitch_crab/db049f1f9c.png","piggy":"https://emoji.slack-edge.com/T9TK3CUKW/piggy/b7762ee8cd.png","pride":"https://emoji.slack-edge.com/T9TK3CUKW/pride/56b1bd3388.png","shipit":"alias:squirrel","simple_smile":{"apple":"https://a.slack-edge.com/80588/img/emoji_2017_12_06/apple/simple_smile.png","google":"https://a.slack-edge.com/80588/img/emoji_2017_12_06/google/simple_smile.png"},"slack":"https://emoji.slack-edge.com/T9TK3CUKW/slack/7d462d2443.png","slack_call":"https://emoji.slack-edge.com/T9TK3CUKW/slack_call/b81fffd6dd.png","squirrel":"https://emoji.slack-edge.com/T9TK3CUKW/squirrel/465f40c0e0.png","thumbsup_all":"https://emoji.slack-edge.com/T9TK3CUKW/thumbsup_all/50096a1020.gif","white_square":"alias:white_large_square"},"ok":true}"#
            )
        )
    }

    @Test
    func `the example of admin.emoji.remove reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts1.Admin.Emoji.Reply.Remove.self,
                #"{"ok":true}"#
            )
        )
    }

    @Test
    func `the example of admin.emoji.rename reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts1.Admin.Emoji.Reply.Rename.self,
                #"{"ok":true}"#
            )
        )
    }

    @Test
    func `the example of admin.inviteRequests.approve reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts1.Admin.InviteRequests.Reply.Approve.self,
                #"{"ok":true}"#
            )
        )
    }

    @Test
    func `the example of admin.inviteRequests.approved.list reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts1.Admin.InviteRequests.Approved.Reply.List.self,
                #"{"ok":true}"#
            )
        )
    }

    @Test
    func `the example of admin.inviteRequests.denied.list reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts1.Admin.InviteRequests.Denied.Reply.List.self,
                #"{"ok":true}"#
            )
        )
    }

    @Test
    func `the example of admin.inviteRequests.deny reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts1.Admin.InviteRequests.Reply.Deny.self,
                #"{"ok":true}"#
            )
        )
    }

    @Test
    func `the example of admin.inviteRequests.list reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts1.Admin.InviteRequests.Reply.List.self,
                #"{"ok":true}"#
            )
        )
    }

    @Test
    func `the example of admin.teams.admins.list reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts1.Admin.Teams.Admins.Reply.List.self,
                #"{"admin_ids":["U1234"],"ok":true}"#
            )
        )
    }

    @Test
    func `the example of admin.teams.create reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts1.Admin.Teams.Reply.Create.self,
                #"{"ok":true,"team":"T12345"}"#
            )
        )
    }

    @Test
    func `the example of admin.teams.list reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts1.Admin.Teams.Reply.List.self,
                #"{"ok":true,"teams":[{"discoverability":"hidden","id":"T1234","name":"My Team","primary_owner":{"email":"bront@slack.com","user_id":"W1234"},"team_url":"https://subarachnoid.slack.com/"}]}"#
            )
        )
    }

    @Test
    func `the example of admin.teams.owners.list reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts1.Admin.Teams.Owners.Reply.List.self,
                #"{"ok":true,"owner_ids":["U1234"]}"#
            )
        )
    }

    @Test
    func `the example of admin.teams.settings.info reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts1.Admin.Teams.Settings.Reply.Info.self,
                #"{"ok":true,"team":{"default_channels":"array","domain":"string","email_domain":"string","enterprise_id":"string","enterprise_name":"string","icon":"array","id":"string","name":"string"}}"#
            )
        )
    }

    @Test
    func `the example of admin.teams.settings.setDefaultChannels reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts1.Admin.Teams.Settings.Reply.SetDefaultChannels.self,
                #"{"ok":true}"#
            )
        )
    }

    @Test
    func `the example of admin.teams.settings.setDescription reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts1.Admin.Teams.Settings.Reply.SetDescription.self,
                #"{"ok":true}"#
            )
        )
    }

    @Test
    func `the example of admin.teams.settings.setDiscoverability reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts1.Admin.Teams.Settings.Reply.SetDiscoverability.self,
                #"{"ok":true}"#
            )
        )
    }

    @Test
    func `the example of admin.teams.settings.setIcon reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts1.Admin.Teams.Settings.Reply.SetIcon.self,
                #"{"ok":true}"#
            )
        )
    }

    @Test
    func `the example of admin.teams.settings.setName reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts1.Admin.Teams.Settings.Reply.SetName.self,
                #"{"ok":true}"#
            )
        )
    }

    @Test
    func `the example of admin.usergroups.addChannels reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts1.Admin.Usergroups.Reply.AddChannels.self,
                #"{"ok":true}"#
            )
        )
    }

    @Test
    func `the example of admin.usergroups.addTeams reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts1.Admin.Usergroups.Reply.AddTeams.self,
                #"{"ok":true}"#
            )
        )
    }

    @Test
    func `the example of admin.usergroups.listChannels reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts1.Admin.Usergroups.Reply.ListChannels.self,
                #"{"channels":[{"id":"C024BE91L","name":"fun","num_members":34,"team_id":"T024BE911"},{"id":"C024BE91K","name":"more fun","team_id":"T024BE912"},{"id":"C024BE91M","is_redacted":true,"name":"public-channel","num_members":34,"team_id":"T024BE911"},{"id":"C024BE91N","name":"some more fun","team_id":"T024BE921"}],"ok":true}"#
            )
        )
    }

    @Test
    func `the example of admin.usergroups.removeChannels reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts1.Admin.Usergroups.Reply.RemoveChannels.self,
                #"{"ok":true}"#
            )
        )
    }

    @Test
    func `the example of admin.users.assign reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts1.Admin.Users.Reply.Assign.self,
                #"{"ok":true}"#
            )
        )
    }

    @Test
    func `the example of admin.users.invite reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts1.Admin.Users.Reply.Invite.self,
                #"{"ok":true}"#
            )
        )
    }

    @Test
    func `the example of admin.users.list reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts1.Admin.Users.Reply.List.self,
                #"{"ok":true,"users":[{"email":"bront@slack.com","id":"T1234","is_admin":false,"is_bot":false,"is_owner":false,"is_primary_owner":false,"is_restricted":false,"is_ultra_restricted":false}]}"#
            )
        )
    }

    @Test
    func `the example of admin.users.remove reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts1.Admin.Users.Reply.Remove.self,
                #"{"ok":true}"#
            )
        )
    }

    @Test
    func `the example of admin.users.session.invalidate reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts1.Admin.Users.Session.Reply.Invalidate.self,
                #"{"ok":true}"#
            )
        )
    }

    @Test
    func `the example of admin.users.session.reset reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts1.Admin.Users.Session.Reply.Reset.self,
                #"{"ok":true}"#
            )
        )
    }

    @Test
    func `the example of admin.users.setAdmin reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts1.Admin.Users.Reply.SetAdmin.self,
                #"{"ok":true}"#
            )
        )
    }

    @Test
    func `the example of admin.users.setExpiration reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts1.Admin.Users.Reply.SetExpiration.self,
                #"{"ok":true}"#
            )
        )
    }

    @Test
    func `the example of admin.users.setOwner reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts1.Admin.Users.Reply.SetOwner.self,
                #"{"ok":true}"#
            )
        )
    }

    @Test
    func `the example of admin.users.setRegular reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts1.Admin.Users.Reply.SetRegular.self,
                #"{"ok":true}"#
            )
        )
    }

    @Test
    func `the example of api.test reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts1.Api.Reply.Test.self,
                #"{"ok":true}"#
            )
        )
    }

    @Test
    func `the example of apps.event.authorizations.list reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts1.Apps.Event.Authorizations.Reply.List.self,
                #"{"authorizations":{"enterprise_id":"string","is_bot":"string","team_id":"string","user_id":"string"},"ok":true}"#
            )
        )
    }

    @Test
    func `the example of apps.permissions.info reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts1.Apps.Permissions.Reply.Info.self,
                #"{"info":{"app_home":{"resources":{"ids":["D0C0NU1Q8","D0BH95DLH"]},"scopes":["chat:write","im:history","im:read"]},"channel":{"resources":{"excluded_ids":[],"ids":["C061FA5PB"],"wildcard":false},"scopes":["channels:read"]},"group":{"resources":{"ids":[]},"scopes":[]},"im":{"resources":{"ids":[]},"scopes":[]},"mpim":{"resources":{"ids":[]},"scopes":[]},"team":{"resources":{"ids":[]},"scopes":[]}},"ok":true}"#
            )
        )
    }

    @Test
    func `the example of apps.permissions.request reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts1.Apps.Permissions.Reply.Request.self,
                #"{"ok":true}"#
            )
        )
    }

    @Test
    func `the example of apps.permissions.resources.list reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts1.Apps.Permissions.Resources.Reply.List.self,
                #"{"ok":true,"resources":[{"id":"T0DES3UAN","type":"team"},{"id":"D024BFF1M","type":"app_home"},{"id":"C024BE91L","type":"channel"}],"response_metadata":{"next_cursor":"dGVhbTpDMUg5UkVTR0w="}}"#
            )
        )
    }

    @Test
    func `the example of apps.permissions.scopes.list reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts1.Apps.Permissions.Scopes.Reply.List.self,
                #"{"ok":true,"scopes":{"app_home":["chat:write","im:history","im:read"],"channel":["channels:history","chat:write"],"group":["chat:write"],"im":["chat:write"],"mpim":["chat:write"],"team":["users:read"],"user":[]}}"#
            )
        )
    }

    @Test
    func `the example of apps.permissions.users.list reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts1.Apps.Permissions.Users.Reply.List.self,
                #"{"ok":true,"resources":[{"id":"U0DES3UAN","scopes":["dnd:write:user","reminders:write:user"]},{"id":"U024BFF1M","scopes":["reminders:write:user"]}],"response_metadata":{"next_cursor":"dGVhbTdPMUg5UkFTT0w="}}"#
            )
        )
    }

    @Test
    func `the example of apps.permissions.users.request reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts1.Apps.Permissions.Users.Reply.Request.self,
                #"{"ok":true}"#
            )
        )
    }

    @Test
    func `the example of apps.uninstall reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts1.Apps.Reply.Uninstall.self,
                #"{"ok":true}"#
            )
        )
    }

    @Test
    func `the example of auth.revoke reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts1.Auth.Reply.Revoke.self,
                #"{"ok":true,"revoked":true}"#
            )
        )
    }

    @Test
    func `the example of auth.test reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts1.Auth.Reply.Test.self,
                #"{"ok":true,"team":"Subarachnoid Workspace","team_id":"T12345678","url":"https://subarachnoid.slack.com/","user":"grace","user_id":"W12345678"}"#
            )
        )
    }

    @Test
    func `the example of bots.info reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts1.Bots.Reply.Info.self,
                #"{"bot":{"app_id":"A161CLERW","deleted":false,"icons":{"image_36":"https://...","image_48":"https://...","image_72":"https://..."},"id":"B061F7JD2","name":"beforebot","updated":1449272004,"user_id":"U012ABCDEF"},"ok":true}"#
            )
        )
    }

    @Test
    func `the example of calls.add reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts1.Calls.Reply.Add.self,
                #"{"ok":true}"#
            )
        )
    }

    @Test
    func `the example of calls.end reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts1.Calls.Reply.End.self,
                #"{"ok":true}"#
            )
        )
    }

    @Test
    func `the example of calls.info reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts1.Calls.Reply.Info.self,
                #"{"ok":true}"#
            )
        )
    }

    @Test
    func `the example of calls.participants.add reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts1.Calls.Participants.Reply.Add.self,
                #"{"ok":true}"#
            )
        )
    }

    @Test
    func `the example of calls.participants.remove reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts1.Calls.Participants.Reply.Remove.self,
                #"{"ok":true}"#
            )
        )
    }

    @Test
    func `the example of calls.update reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts1.Calls.Reply.Update.self,
                #"{"ok":true}"#
            )
        )
    }

    @Test
    func `the example of chat.delete reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts1.Chat.Reply.Delete.self,
                #"{"channel":"C024BE91L","ok":true,"ts":"1401383885.000061"}"#
            )
        )
    }

    @Test
    func `the example of chat.deleteScheduledMessage reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts1.Chat.Reply.DeleteScheduledMessage.self,
                #"{"ok":true}"#
            )
        )
    }

    @Test
    func `the example of chat.getPermalink reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts1.Chat.Reply.GetPermalink.self,
                #"{"channel":"C1H9RESGA","ok":true,"permalink":"https://ghostbusters.slack.com/archives/C1H9RESGA/p135854651500008"}"#
            )
        )
    }

    @Test
    func `the example of chat.meMessage reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts1.Chat.Reply.MeMessage.self,
                #"{"channel":"C024BE7LR","ok":true,"ts":"1417671948.000006"}"#
            )
        )
    }

    @Test
    func `the example of chat.postEphemeral reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts1.Chat.Reply.PostEphemeral.self,
                #"{"message_ts":"1502210682.580145","ok":true}"#
            )
        )
    }

    @Test
    func `the example of chat.postMessage reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts1.Chat.Reply.PostMessage.self,
                #"{"channel":"C1H9RESGL","message":{"attachments":[{"fallback":"This is an attachment's fallback","id":1,"text":"This is an attachment"}],"bot_id":"B19LU7CSY","subtype":"bot_message","text":"Here's a message for you","ts":"1503435956.000247","type":"message","username":"ecto1"},"ok":true,"ts":"1503435956.000247"}"#
            )
        )
    }

    @Test
    func `the example of chat.scheduleMessage reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts1.Chat.Reply.ScheduleMessage.self,
                #"{"channel":"C1H9RESGL","message":{"attachments":[{"fallback":"This is an attachment's fallback","id":1,"text":"This is an attachment"}],"bot_id":"B19LU7CSY","subtype":"bot_message","text":"Here's a message for you in the future","type":"delayed_message","username":"ecto1"},"ok":true,"post_at":"1562180400","scheduled_message_id":"Q1298393284"}"#
            )
        )
    }

    @Test
    func `the example of chat.scheduledMessages.list reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts1.Chat.ScheduledMessages.Reply.List.self,
                #"{"ok":true,"response_metadata":{"next_cursor":""},"scheduled_messages":[{"channel_id":"C1H9RESGL","date_created":1551891734,"id":1298393284,"post_at":1551991428,"text":"Here's a message for you in the future"}]}"#
            )
        )
    }

    @Test
    func `the example of chat.unfurl reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts1.Chat.Reply.Unfurl.self,
                #"{"ok":true}"#
            )
        )
    }

    @Test
    func `the example of chat.update reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts1.Chat.Reply.Update.self,
                #"{"channel":"C024BE91L","message":{"text":"Updated text you carefully authored","user":"U34567890"},"ok":true,"text":"Updated text you carefully authored","ts":"1401383885.000061"}"#
            )
        )
    }

    @Test
    func `the example of conversations.archive reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts2.Conversations.Reply.Archive.self,
                #"{"ok":true}"#
            )
        )
    }

    @Test
    func `the example of conversations.close reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts2.Conversations.Reply.Close.self,
                #"{"ok":true}"#
            )
        )
    }

    @Test
    func `the example of conversations.create reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts2.Conversations.Reply.Create.self,
                #"{"channel":{"created":1504554479,"creator":"U0123456","id":"C0EAQDV4Z","is_archived":false,"is_channel":true,"is_ext_shared":false,"is_general":false,"is_group":false,"is_im":false,"is_member":true,"is_mpim":false,"is_org_shared":false,"is_pending_ext_shared":false,"is_private":false,"is_shared":false,"last_read":"0000000000.000000","latest":null,"name":"endeavor","name_normalized":"endeavor","pending_shared":[],"previous_names":[],"priority":0,"purpose":{"creator":"","last_set":0,"value":""},"topic":{"creator":"","last_set":0,"value":""},"unlinked":0,"unread_count":0,"unread_count_display":0},"ok":true}"#
            )
        )
    }

    @Test
    func `the example of conversations.history reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts2.Conversations.Reply.History.self,
                #"{"has_more":true,"messages":[{"text":"I find you punny and would like to smell your nose letter","ts":"1512085950.000216","type":"message","user":"U012AB3CDE"},{"text":"What, you want to smell my shoes better?","ts":"1512104434.000490","type":"message","user":"U061F7AUR"}],"ok":true,"pin_count":0,"response_metadata":{"next_cursor":"bmV4dF90czoxNTEyMDg1ODYxMDAwNTQz"}}"#
            )
        )
    }

    @Test
    func `the example of conversations.info reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts2.Conversations.Reply.Info.self,
                #"{"channel":{"created":1449252889,"creator":"W012A3BCD","id":"C012AB3CD","is_archived":false,"is_channel":true,"is_ext_shared":false,"is_general":true,"is_group":false,"is_im":false,"is_member":true,"is_mpim":false,"is_org_shared":false,"is_pending_ext_shared":false,"is_private":false,"is_read_only":false,"is_shared":false,"last_read":"1502126650.228446","locale":"en-US","name":"general","name_normalized":"general","parent_conversation":null,"pending_shared":[],"previous_names":["specifics","abstractions","etc"],"purpose":{"creator":"W012A3BCD","last_set":1449709364,"value":"This part of the workspace is for fun. Make fun here."},"topic":{"creator":"W012A3BCD","last_set":1449709364,"value":"For public discussion of generalities"},"unlinked":0},"ok":true}"#
            )
        )
    }

    @Test
    func `the example of conversations.invite reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts2.Conversations.Reply.Invite.self,
                #"{"channel":{"created":1449252889,"creator":"W012A3BCD","id":"C012AB3CD","is_archived":false,"is_channel":true,"is_ext_shared":false,"is_general":true,"is_group":false,"is_im":false,"is_member":true,"is_mpim":false,"is_org_shared":false,"is_pending_ext_shared":false,"is_private":false,"is_read_only":false,"is_shared":false,"last_read":"1502126650.228446","locale":"en-US","name":"general","name_normalized":"general","num_members":23,"pending_shared":[],"previous_names":["specifics","abstractions","etc"],"purpose":{"creator":"W012A3BCD","last_set":1449709364,"value":"This part of the workspace is for fun. Make fun here."},"topic":{"creator":"W012A3BCD","last_set":1449709364,"value":"For public discussion of generalities"},"unlinked":0},"ok":true}"#
            )
        )
    }

    @Test
    func `the example of conversations.join reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts2.Conversations.Reply.Join.self,
                #"{"channel":{"created":1449252889,"creator":"U061F7AUR","id":"C061EG9SL","is_archived":false,"is_channel":true,"is_ext_shared":false,"is_general":true,"is_group":false,"is_im":false,"is_member":true,"is_mpim":false,"is_org_shared":false,"is_pending_ext_shared":false,"is_private":false,"is_shared":false,"name":"general","name_normalized":"general","pending_shared":[],"previous_names":[],"purpose":{"creator":"","last_set":0,"value":"For widget discussion"},"topic":{"creator":"","last_set":0,"value":"Which widget do you worry about?"},"unlinked":0},"ok":true,"response_metadata":{"warnings":["already_in_channel"]},"warning":"already_in_channel"}"#
            )
        )
    }

    @Test
    func `the example of conversations.kick reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts2.Conversations.Reply.Kick.self,
                #"{"ok":true}"#
            )
        )
    }

    @Test
    func `the example of conversations.leave reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts2.Conversations.Reply.Leave.self,
                #"{"ok":true}"#
            )
        )
    }

    @Test
    func `the example of conversations.list reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts2.Conversations.Reply.List.self,
                #"{"channels":[{"created":1449252889,"creator":"U012A3CDE","id":"C012AB3CD","is_archived":false,"is_channel":true,"is_ext_shared":false,"is_general":true,"is_group":false,"is_im":false,"is_member":true,"is_mpim":false,"is_org_shared":false,"is_pending_ext_shared":false,"is_private":false,"is_shared":false,"name":"general","name_normalized":"general","num_members":4,"pending_shared":[],"previous_names":[],"purpose":{"creator":"","last_set":0,"value":"This channel is for team-wide communication and announcements. All team members are in this channel."},"topic":{"creator":"","last_set":0,"value":"Company-wide announcements and work-based matters"},"unlinked":0},{"created":1449252889,"creator":"U061F7AUR","id":"C061EG9T2","is_archived":false,"is_channel":true,"is_ext_shared":false,"is_general":false,"is_group":false,"is_im":false,"is_member":true,"is_mpim":false,"is_org_shared":false,"is_pending_ext_shared":false,"is_private":false,"is_shared":false,"name":"random","name_normalized":"random","num_members":4,"pending_shared":[],"previous_names":[],"purpose":{"creator":"","last_set":0,"value":"A place for non-work-related flimflam, faffing, hodge-podge or jibber-jabber you'd prefer to keep out of more focused work-related channels."},"topic":{"creator":"","last_set":0,"value":"Non-work banter and water cooler conversation"},"unlinked":0}],"ok":true,"response_metadata":{"next_cursor":"dGVhbTpDMDYxRkE1UEI="}}"#
            )
        )
    }

    @Test
    func `the example of conversations.mark reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts2.Conversations.Reply.Mark.self,
                #"{"ok":true}"#
            )
        )
    }

    @Test
    func `the example of conversations.members reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts2.Conversations.Reply.Members.self,
                #"{"members":["U023BECGF","U061F7AUR","W012A3CDE"],"ok":true,"response_metadata":{"next_cursor":"e3VzZXJfaWQ6IFcxMjM0NTY3fQ=="}}"#
            )
        )
    }

    @Test
    func `the example of conversations.open reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts2.Conversations.Reply.Open.self,
                #"{"channel":{"id":"D069C7QFK"},"ok":true}"#
            )
        )
    }

    @Test
    func `the example of conversations.rename reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts2.Conversations.Reply.Rename.self,
                #"{"channel":{"created":1449252889,"creator":"W012A3BCD","id":"C012AB3CD","is_archived":false,"is_channel":true,"is_ext_shared":false,"is_general":true,"is_group":false,"is_im":false,"is_member":true,"is_mpim":false,"is_org_shared":false,"is_pending_ext_shared":false,"is_private":false,"is_read_only":false,"is_shared":false,"last_read":"1502126650.228446","locale":"en-US","name":"general","name_normalized":"general","num_members":23,"pending_shared":[],"previous_names":["specifics","abstractions","etc"],"purpose":{"creator":"W012A3BCD","last_set":1449709364,"value":"This part of the workspace is for fun. Make fun here."},"topic":{"creator":"W012A3BCD","last_set":1449709364,"value":"For public discussion of generalities"},"unlinked":0},"ok":true}"#
            )
        )
    }

    @Test
    func `the example of conversations.replies reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts2.Conversations.Reply.Replies.self,
                #"{"has_more":true,"messages":[{"last_read":"1484678597.521003","reply_count":3,"subscribed":true,"text":"island","thread_ts":"1482960137.003543","ts":"1482960137.003543","type":"message","unread_count":0,"user":"U061F7AUR"},{"parent_user_id":"U061F7AUR","text":"one island","thread_ts":"1482960137.003543","ts":"1483037603.017503","type":"message","user":"U061F7AUR"},{"parent_user_id":"U061F7AUR","text":"two island","thread_ts":"1482960137.003543","ts":"1483051909.018632","type":"message","user":"U061F7AUR"},{"parent_user_id":"U061F7AUR","text":"three for the land","thread_ts":"1482960137.003543","ts":"1483125339.020269","type":"message","user":"U061F7AUR"}],"ok":true,"response_metadata":{"next_cursor":"bmV4dF90czoxNDg0Njc4MjkwNTE3MDkx"}}"#
            )
        )
    }

    @Test
    func `the example of conversations.setPurpose reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts2.Conversations.Reply.SetPurpose.self,
                #"{"ok":true}"#
            )
        )
    }

    @Test
    func `the example of conversations.setTopic reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts2.Conversations.Reply.SetTopic.self,
                #"{"ok":true}"#
            )
        )
    }

    @Test
    func `the example of conversations.unarchive reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts2.Conversations.Reply.Unarchive.self,
                #"{"ok":true}"#
            )
        )
    }

    @Test
    func `the example of dialog.open reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts2.Dialog.Reply.Open.self,
                #"{"ok":true}"#
            )
        )
    }

    @Test
    func `the example of dnd.endDnd reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts2.Dnd.Reply.EndDnd.self,
                #"{"ok":true}"#
            )
        )
    }

    @Test
    func `the example of dnd.endSnooze reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts2.Dnd.Reply.EndSnooze.self,
                #"{"ok":true}"#
            )
        )
    }

    @Test
    func `the example of dnd.info reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts2.Dnd.Reply.Info.self,
                #"{"ok":true}"#
            )
        )
    }

    @Test
    func `the example of dnd.setSnooze reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts2.Dnd.Reply.SetSnooze.self,
                #"{"ok":true}"#
            )
        )
    }

    @Test
    func `the example of dnd.teamInfo reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts2.Dnd.Reply.TeamInfo.self,
                #"{"ok":true,"users":{"U023BECGF":{"dnd_enabled":true,"next_dnd_end_ts":1450423800,"next_dnd_start_ts":1450387800},"W058CJVAA":{"dnd_enabled":false,"next_dnd_end_ts":1,"next_dnd_start_ts":1}}}"#
            )
        )
    }

    @Test
    func `the example of emoji.list reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts2.Emoji.Reply.List.self,
                #"{"ok":true}"#
            )
        )
    }

    @Test
    func `the example of files.comments.delete reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts2.Files.Comments.Reply.Delete.self,
                #"{"ok":true}"#
            )
        )
    }

    @Test
    func `the example of files.delete reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts2.Files.Reply.Delete.self,
                #"{"ok":true}"#
            )
        )
    }

    @Test
    func `the example of files.info reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts2.Files.Reply.Info.self,
                #"{"comments":[],"file":{"channels":["C0T8SE4AU"],"comments_count":0,"created":1531763342,"deanimate_gif":"https://.../tedair_deanimate_gif.png","display_as_bot":false,"editable":false,"external_type":"","filetype":"gif","groups":[],"has_rich_preview":false,"id":"F0S43PZDF","image_exif_rotation":1,"ims":[],"is_external":false,"is_public":true,"is_starred":false,"mimetype":"image/gif","mode":"hosted","name":"tedair.gif","original_h":226,"original_w":176,"permalink":"https://.../tedair.gif","permalink_public":"https://.../...","pjpeg":"https://.../tedair_pjpeg.jpg","pretty_type":"GIF","public_url_shared":false,"shares":{"public":{"C0T8SE4AU":[{"channel_name":"file-under","latest_reply":"1531763348.000001","reply_count":1,"reply_users":["U061F7AUR"],"reply_users_count":1,"team_id":"T061EG9R6","thread_ts":"1531763273.000015","ts":"1531763348.000001"}]}},"size":137531,"thumb_160":"https://.../tedair_=_160.png","thumb_360":"https://.../tedair_360.png","thumb_360_gif":"https://.../tedair_360.gif","thumb_360_h":226,"thumb_360_w":176,"thumb_64":"https://.../tedair_64.png","thumb_80":"https://.../tedair_80.png","timestamp":1531763342,"title":"tedair.gif","url_private":"https://.../tedair.gif","url_private_download":"https://.../tedair.gif","user":"U061F7AUR","username":""},"ok":true,"response_metadata":{"next_cursor":"dGVhbTpDMUg5UkVTR0w="}}"#
            )
        )
    }

    @Test
    func `the example of files.list reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts2.Files.Reply.List.self,
                #"{"files":[{"channels":["C0T8SE4AU"],"comments_count":0,"created":1531763254,"deanimate_gif":"https://.../billair_deanimate_gif.png","display_as_bot":false,"editable":false,"external_type":"","filetype":"gif","groups":[],"id":"F0S43P1CZ","image_exif_rotation":1,"ims":[],"is_external":false,"is_public":true,"mimetype":"image/gif","mode":"hosted","name":"billair.gif","original_h":226,"original_w":176,"permalink":"https://.../billair.gif","permalink_public":"https://.../...","pjpeg":"https://.../billair_pjpeg.jpg","pretty_type":"GIF","public_url_shared":false,"size":144538,"thumb_160":"https://.../billair_=_160.png","thumb_360":"https://.../billair_360.png","thumb_360_gif":"https://.../billair_360.gif","thumb_360_h":226,"thumb_360_w":176,"thumb_64":"https://.../billair_64.png","thumb_80":"https://.../billair_80.png","timestamp":1531763254,"title":"billair.gif","url_private":"https://.../billair.gif","url_private_download":"https://.../billair.gif","user":"U061F7AUR","username":""},{"channels":["C0T8SE4AU"],"comments_count":0,"created":1531763342,"deanimate_gif":"https://.../tedair_deanimate_gif.png","display_as_bot":false,"editable":false,"external_type":"","filetype":"gif","groups":[],"id":"F0S43PZDF","image_exif_rotation":1,"ims":[],"is_external":false,"is_public":true,"mimetype":"image/gif","mode":"hosted","name":"tedair.gif","original_h":226,"original_w":176,"permalink":"https://.../tedair.gif","permalink_public":"https://.../...","pjpeg":"https://.../tedair_pjpeg.jpg","pretty_type":"GIF","public_url_shared":false,"size":137531,"thumb_160":"https://.../tedair_=_160.png","thumb_360":"https://.../tedair_360.png","thumb_360_gif":"https://.../tedair_360.gif","thumb_360_h":226,"thumb_360_w":176,"thumb_64":"https://.../tedair_64.png","thumb_80":"https://.../tedair_80.png","timestamp":1531763342,"title":"tedair.gif","url_private":"https://.../tedair.gif","url_private_download":"https://.../tedair.gif","user":"U061F7AUR","username":""}],"ok":true,"paging":{"count":100,"page":1,"pages":1,"total":2}}"#
            )
        )
    }

    @Test
    func `the example of files.remote.add reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts2.Files.Remote.Reply.Add.self,
                #"{"ok":true}"#
            )
        )
    }

    @Test
    func `the example of files.remote.info reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts2.Files.Remote.Reply.Info.self,
                #"{"ok":true}"#
            )
        )
    }

    @Test
    func `the example of files.remote.list reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts2.Files.Remote.Reply.List.self,
                #"{"ok":true}"#
            )
        )
    }

    @Test
    func `the example of files.remote.remove reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts2.Files.Remote.Reply.Remove.self,
                #"{"ok":true}"#
            )
        )
    }

    @Test
    func `the example of files.remote.share reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts2.Files.Remote.Reply.Share.self,
                #"{"ok":true}"#
            )
        )
    }

    @Test
    func `the example of files.remote.update reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts2.Files.Remote.Reply.Update.self,
                #"{"ok":true}"#
            )
        )
    }

    @Test
    func `the example of files.revokePublicURL reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts2.Files.Reply.RevokePublicURL.self,
                #"{"ok":true}"#
            )
        )
    }

    @Test
    func `the example of files.sharedPublicURL reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts2.Files.Reply.SharedPublicURL.self,
                #"{"ok":true}"#
            )
        )
    }

    @Test
    func `the example of files.upload reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts2.Files.Reply.Upload.self,
                #"{"file":{"channels":[],"comments_count":0,"created":1532293501,"display_as_bot":false,"editable":false,"external_type":"","filetype":"gif","groups":[],"has_rich_preview":false,"id":"F0TD00400","image_exif_rotation":1,"ims":["D0L4B9P0Q"],"is_external":false,"is_public":false,"is_starred":false,"mimetype":"image/jpeg","mode":"hosted","name":"dramacat.gif","original_h":366,"original_w":526,"permalink":"https://.../dramacat.gif","permalink_public":"https://.../More-Path-Components","pretty_type":"JPEG","public_url_shared":false,"shares":{"private":{"D0L4B9P0Q":[{"reply_count":0,"reply_users":[],"reply_users_count":0,"ts":"1532293503.000001"}]}},"size":43518,"thumb_160":"https://.../dramacat_160.gif","thumb_360":"https://.../dramacat_360.gif","thumb_360_h":250,"thumb_360_w":360,"thumb_480":"https://.../dramacat_480.gif","thumb_480_h":334,"thumb_480_w":480,"thumb_64":"https://.../dramacat_64.gif","thumb_80":"https://.../dramacat_80.gif","timestamp":1532293501,"title":"dramacat","url_private":"https://.../dramacat.gif","url_private_download":"https://.../dramacat.gif","user":"U0L4B9NSU","username":""},"ok":true}"#
            )
        )
    }

    @Test
    func `the example of migration.exchange reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts2.Migration.Reply.Exchange.self,
                #"{"enterprise_id":"E1KQTNXE1","invalid_user_ids":["U21ABZZXX"],"ok":true,"team_id":"T1KR7PE1W","user_id_map":{"U06UBSUN5":"W06M56XJM","U06UBSVB3":"W06PUUDLY","U06UBSVDX":"W06PUUDMW","U06UEB62U":"W06PTT6GH","W06UAZ65Q":"W06UAZ65Q"}}"#
            )
        )
    }

    @Test
    func `the example of oauth.access reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts2.Oauth.Reply.Access.self,
                #"{"access_token":"xoxp-XXXXXXXX-XXXXXXXX-XXXXX","enterprise_id":null,"scope":"groups:write","team_id":"TXXXXXXXXX","team_name":"Wyld Stallyns LLC"}"#
            )
        )
    }

    @Test
    func `the example of oauth.token reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts2.Oauth.Reply.Token.self,
                #"{"access_token":"xoxa-access-token-string","app_id":"A012345678","app_user_id":"U0AB12ABC","authorizing_user_id":"U0HTT3Q0G","installer_user_id":"U061F7AUR","ok":true,"permissions":[{"resource_id":0,"resource_type":"channel","scopes":["channels:read","chat:write:user"]}],"single_channel_id":"C061EG9T2","team_id":"T061EG9Z9","team_name":"Subarachnoid Workspace","token_type":"app"}"#
            )
        )
    }

    @Test
    func `the example of oauth.v2.access reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts2.Oauth.V2.Reply.Access.self,
                #"{"access_token":"placeholder","app_id":"A0KRD7HC3","authed_user":{"access_token":"xoxp-1234","id":"U1234","scope":"chat:write","token_type":"user"},"bot_user_id":"U0KRQLJ9H","enterprise":{"id":"E12345678","name":"slack-sports"},"ok":true,"scope":"commands,incoming-webhook","team":{"id":"T9TK3CUKW","name":"Slack Softball Team"},"token_type":"bot"}"#
            )
        )
    }

    @Test
    func `the example of pins.add reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts2.Pins.Reply.Add.self,
                #"{"ok":true}"#
            )
        )
    }

    @Test
    func `the example of pins.list reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts2.Pins.Reply.List.self,
                #"{"items":[{"channel":"C2U86NC6H","created":1508881078,"created_by":"U2U85N1RZ","message":{"permalink":"https://hitchhikers.slack.com/archives/C2U86NC6H/p1508197641000151","pinned_to":["C2U86NC6H"],"text":"What is the meaning of life?","ts":"1508197641.000151","type":"message","user":"U2U85N1RZ"},"type":"message"},{"channel":"C2U86NC6H","created":1508880991,"created_by":"U2U85N1RZ","message":{"permalink":"https://hitchhikers.slack.com/archives/C2U86NC6H/p1508284197000015","pinned_to":["C2U86NC6H"],"text":"The meaning of life, the universe, and everything is 42.","ts":"1503289197.000015","type":"message","user":"U2U85N1RZ"},"type":"message"}],"ok":true}"#
            )
        )
    }

    @Test
    func `the example of pins.remove reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts2.Pins.Reply.Remove.self,
                #"{"ok":true}"#
            )
        )
    }

    @Test
    func `the example of reactions.add reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts2.Reactions.Reply.Add.self,
                #"{"ok":true}"#
            )
        )
    }

    @Test
    func `the example of reactions.get reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts2.Reactions.Reply.Get.self,
                #"{"file":{"channels":["C2U7V2YA2"],"comments_count":1,"created":1507850315,"groups":[],"id":"F7H0D7ZA4","ims":[],"name":"computer.gif","reactions":[{"count":1,"name":"stuck_out_tongue_winking_eye","users":["U2U85N1RV"]}],"timestamp":1507850315,"title":"computer.gif","user":"U2U85N1RV"},"ok":true,"type":"file"}"#
            )
        )
    }

    @Test
    func `the example of reactions.list reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts2.Reactions.Reply.List.self,
                #"{"items":[{"channel":"C3UKJTQAC","message":{"bot_id":"B4VLRLMKJ","reactions":[{"count":1,"name":"robot_face","users":["U2U85N1RV"]}],"subtype":"bot_message","text":"Hello from Python! :tada:","ts":"1507849573.000090","username":"Shipit Notifications"},"type":"message"},{"comment":{"comment":"This is a file comment","created":1508286096,"id":"Fc7LP08P1U","reactions":[{"count":1,"name":"white_check_mark","users":["U2U85N1RV"]}],"timestamp":1508286096,"type":"file_comment","user":"U2U85N1RV"},"file":{"channels":["C2U7V2YA2"],"comments_count":1,"created":1507850315,"reactions":[{"count":1,"name":"stuck_out_tongue_winking_eye","users":["U2U85N1RV"]}],"title":"computer.gif","user":"U2U85N1RV","username":""}},{"file":{"channels":["C2U7V2YA2"],"comments_count":1,"created":1507850315,"id":"F7H0D7ZA4","name":"computer.gif","reactions":[{"count":1,"name":"stuck_out_tongue_winking_eye","users":["U2U85N1RV"]}],"size":1639034,"title":"computer.gif","user":"U2U85N1RV","username":""},"type":"file"}],"ok":true,"response_metadata":{"next_cursor":"dGVhbTpDMUg5UkVTR0w="}}"#
            )
        )
    }

    @Test
    func `the example of reactions.remove reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts2.Reactions.Reply.Remove.self,
                #"{"ok":true}"#
            )
        )
    }

    @Test
    func `the example of reminders.add reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts2.Reminders.Reply.Add.self,
                #"{"ok":true}"#
            )
        )
    }

    @Test
    func `the example of reminders.complete reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts2.Reminders.Reply.Complete.self,
                #"{"ok":true}"#
            )
        )
    }

    @Test
    func `the example of reminders.delete reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts2.Reminders.Reply.Delete.self,
                #"{"ok":true}"#
            )
        )
    }

    @Test
    func `the example of reminders.info reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts2.Reminders.Reply.Info.self,
                #"{"ok":true}"#
            )
        )
    }

    @Test
    func `the example of reminders.list reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts2.Reminders.Reply.List.self,
                #"{"ok":true}"#
            )
        )
    }

    @Test
    func `the example of rtm.connect reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts2.Rtm.Reply.Connect.self,
                #"{"ok":true,"self":{"id":"U4X318ZMZ","name":"robotoverlord"},"team":{"domain":"slackdemo","id":"T2U81E2FP","name":"SlackDemo"},"url":"wss://..."}"#
            )
        )
    }

    @Test
    func `the example of search.messages reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts2.Search.Reply.Messages.self,
                #"{"messages":{"matches":[{"channel":{"id":"C12345678","is_ext_shared":false,"is_mpim":false,"is_org_shared":false,"is_pending_ext_shared":false,"is_private":false,"is_shared":false,"name":"general","pending_shared":[]},"iid":"cb64bdaa-c1e8-4631-8a91-0f78080113e9","permalink":"https://hitchhikers.slack.com/archives/C12345678/p1508284197000015","team":"T12345678","text":"The meaning of life the universe and everything is 42.","ts":"1508284197.000015","type":"message","user":"U2U85N1RV","username":"roach"},{"channel":{"id":"C12345678","is_ext_shared":false,"is_mpim":false,"is_org_shared":false,"is_pending_ext_shared":false,"is_private":false,"is_shared":false,"name":"random","pending_shared":[]},"iid":"9a00d3c9-bd2d-45b0-988b-6cff99ae2a90","permalink":"https://hitchhikers.slack.com/archives/C12345678/p1508795665000236","team":"T12345678","text":"The meaning of life the universe and everything is 101010","ts":"1508795665.000236","type":"message","user":"","username":"robot overlord"}],"pagination":{"first":1,"last":2,"page":1,"page_count":1,"per_page":20,"total_count":2},"paging":{"count":20,"page":1,"pages":1,"total":2},"total":2},"ok":true,"query":"The meaning of life the universe and everything"}"#
            )
        )
    }

    @Test
    func `the example of stars.add reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts2.Stars.Reply.Add.self,
                #"{"ok":true}"#
            )
        )
    }

    @Test
    func `the example of stars.list reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts2.Stars.Reply.List.self,
                #"{"ok":true}"#
            )
        )
    }

    @Test
    func `the example of stars.remove reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts2.Stars.Reply.Remove.self,
                #"{"ok":true}"#
            )
        )
    }

    @Test
    func `the example of team.accessLogs reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts2.Team.Reply.AccessLogs.self,
                #"{"logins":[{"count":1,"country":"US","date_first":1422922864,"date_last":1422922864,"ip":"127.0.0.1","isp":"BigCo ISP","region":"CA","user_agent":"SlackWeb Mozilla/5.0 (Macintosh; Intel Mac OS X 10_10_2) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/41.0.2272.35 Safari/537.36","user_id":"U45678","username":"alice"},{"count":1,"country":"US","date_first":1422922493,"date_last":1422922493,"ip":"127.0.0.1","isp":"BigCo ISP","region":"CA","user_agent":"SlackWeb Mozilla/5.0 (iPhone; CPU iPhone OS 8_1_3 like Mac OS X) AppleWebKit/600.1.4 (KHTML, like Gecko) Version/8.0 Mobile/12B466 Safari/600.1.4","user_id":"U12345","username":"white_rabbit"}],"ok":true,"paging":{"count":100,"page":1,"pages":1,"total":2}}"#
            )
        )
    }

    @Test
    func `the example of team.billableInfo reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts2.Team.Reply.BillableInfo.self,
                #"{"billable_info":{"U02UCPE1R":{"billing_active":true},"U02UEBSD2":{"billing_active":true},"U0632EWRW":{"billing_active":false}},"ok":true}"#
            )
        )
    }

    @Test
    func `the example of team.info reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts2.Team.Reply.Info.self,
                #"{"ok":true,"team":{"domain":"example","email_domain":"example.com","enterprise_id":"E1234A12AB","enterprise_name":"Umbrella Corporation","icon":{"image_102":"https://...","image_132":"https://...","image_34":"https://...","image_44":"https://...","image_68":"https://...","image_88":"https://...","image_default":true},"id":"T12345","name":"My Team"}}"#
            )
        )
    }

    @Test
    func `the example of team.integrationLogs reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts2.Team.Reply.IntegrationLogs.self,
                #"{"ok":true}"#
            )
        )
    }

    @Test
    func `the example of team.profile.get reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts2.Team.Profile.Reply.Get.self,
                #"{"ok":true,"profile":{"fields":[{"hint":"Enter the extension to reach your desk","id":"Xf06054AAA","is_hidden":1,"label":"Phone extension","options":null,"ordering":0,"possible_values":null,"type":"text"},{"hint":"When you were born","id":"Xf06054BBB","label":"Date of birth","options":null,"ordering":1,"possible_values":null,"type":"date"},{"hint":"Enter a link to your Facebook profile","id":"Xf06054CCC","label":"Facebook","options":null,"ordering":2,"possible_values":null,"type":"link"},{"hint":"Hogwarts, obviously","id":"Xf06054DDD","label":"House","options":null,"ordering":3,"possible_values":["Gryffindor","Hufflepuff","Ravenclaw","Slytherin"],"type":"options_list"},{"hint":"Office location (LDAP)","id":"Xf06054EEE","label":"Location","options":{"is_protected":1},"ordering":4,"possible_values":null,"type":"text"},{"hint":"The boss","id":"Xf06054FFF","label":"Manager","options":null,"ordering":5,"possible_values":null,"type":"user"}]}}"#
            )
        )
    }

    @Test
    func `the example of usergroups.create reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts2.Usergroups.Reply.Create.self,
                #"{"ok":true}"#
            )
        )
    }

    @Test
    func `the example of usergroups.disable reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts2.Usergroups.Reply.Disable.self,
                #"{"ok":true}"#
            )
        )
    }

    @Test
    func `the example of usergroups.enable reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts2.Usergroups.Reply.Enable.self,
                #"{"ok":true}"#
            )
        )
    }

    @Test
    func `the example of usergroups.list reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts2.Usergroups.Reply.List.self,
                #"{"ok":true,"usergroups":[{"auto_type":"admin","created_by":"USLACKBOT","date_create":1446598059,"date_delete":0,"date_update":1446670362,"deleted_by":null,"description":"A group of all Administrators on your team.","handle":"admins","id":"S0614TZR7","is_external":false,"is_usergroup":true,"name":"Team Admins","prefs":{"channels":[],"groups":[]},"team_id":"T060RNRCH","updated_by":"U060RNRCZ","user_count":"2"},{"auto_type":"owner","created_by":"USLACKBOT","date_create":1446678371,"date_delete":0,"date_update":1446678371,"deleted_by":null,"description":"A group of all Owners on your team.","handle":"owners","id":"S06158AV7","is_external":false,"is_usergroup":true,"name":"Team Owners","prefs":{"channels":[],"groups":[]},"team_id":"T060RNRCH","updated_by":"USLACKBOT","user_count":"1"},{"auto_type":null,"created_by":"U060RNRCZ","date_create":1446746793,"date_delete":1446748865,"date_update":1446747767,"deleted_by":null,"description":"Marketing gurus, PR experts and product advocates.","handle":"marketing-team","id":"S0615G0KT","is_external":false,"is_usergroup":true,"name":"Marketing Team","prefs":{"channels":[],"groups":[]},"team_id":"T060RNRCH","updated_by":"U060RNRCZ","user_count":"0"}]}"#
            )
        )
    }

    @Test
    func `the example of usergroups.update reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts2.Usergroups.Reply.Update.self,
                #"{"ok":true,"usergroup":{"auto_type":null,"created_by":"U060R4BJ4","date_create":1447096577,"date_delete":0,"date_update":1447102109,"deleted_by":null,"description":"Marketing gurus, PR experts and product advocates.","handle":"marketing-team","id":"S0616NG6M","is_external":false,"is_usergroup":true,"name":"Marketing Team","prefs":{"channels":[],"groups":[]},"team_id":"T060R4BHN","updated_by":"U060R4BJ4","user_count":1,"users":["U060R4BJ4","U060RNRCZ"]}}"#
            )
        )
    }

    @Test
    func `the example of usergroups.users.list reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts2.Usergroups.Users.Reply.List.self,
                #"{"ok":true,"users":["U060R4BJ4","W123A4BC5"]}"#
            )
        )
    }

    @Test
    func `the example of usergroups.users.update reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts2.Usergroups.Users.Reply.Update.self,
                #"{"ok":true,"usergroup":{"auto_type":null,"created_by":"U060R4BJ4","date_create":1447096577,"date_delete":0,"date_update":1447102109,"deleted_by":null,"description":"Marketing gurus, PR experts and product advocates.","handle":"marketing-team","id":"S0616NG6M","is_external":false,"is_usergroup":true,"name":"Marketing Team","prefs":{"channels":[],"groups":[]},"team_id":"T060R4BHN","updated_by":"U060R4BJ4","user_count":1,"users":["U060R4BJ4","U060RNRCZ"]}}"#
            )
        )
    }

    @Test
    func `the example of users.conversations reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts2.Users.Reply.Conversations.self,
                #"{"channels":[{"created":1449252889,"creator":"U012A3CDE","id":"C012AB3CD","is_archived":false,"is_channel":true,"is_ext_shared":false,"is_general":true,"is_group":false,"is_im":false,"is_mpim":false,"is_org_shared":false,"is_pending_ext_shared":false,"is_private":false,"is_shared":false,"name":"general","name_normalized":"general","pending_shared":[],"previous_names":[],"purpose":{"creator":"","last_set":0,"value":"This channel is for team-wide communication and announcements. All team members are in this channel."},"topic":{"creator":"","last_set":0,"value":"Company-wide announcements and work-based matters"},"unlinked":0},{"created":1449252889,"creator":"U061F7AUR","id":"C061EG9T2","is_archived":false,"is_channel":true,"is_ext_shared":false,"is_general":false,"is_group":false,"is_im":false,"is_mpim":false,"is_org_shared":false,"is_pending_ext_shared":false,"is_private":false,"is_shared":false,"name":"random","name_normalized":"random","pending_shared":[],"previous_names":[],"purpose":{"creator":"","last_set":0,"value":"A place for non-work-related flimflam, faffing, hodge-podge or jibber-jabber you'd prefer to keep out of more focused work-related channels."},"topic":{"creator":"","last_set":0,"value":"Non-work banter and water cooler conversation"},"unlinked":0}],"ok":true,"response_metadata":{"next_cursor":"dGVhbTpDMDYxRkE1UEI="}}"#
            )
        )
    }

    @Test
    func `the example of users.deletePhoto reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts2.Users.Reply.DeletePhoto.self,
                #"{"ok":true}"#
            )
        )
    }

    @Test
    func `the example of users.getPresence reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts2.Users.Reply.GetPresence.self,
                #"{"ok":true,"presence":"active"}"#
            )
        )
    }

    @Test
    func `the example of users.identity reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts2.Users.Reply.Identity.self,
                #"{"ok":true,"team":{"id":"T0G9PQBBK"},"user":{"id":"U0G9QF9C6","name":"Sonny Whether"}}"#
            )
        )
    }

    @Test
    func `the example of users.info reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts2.Users.Reply.Info.self,
                #"{"ok":true,"user":{"color":"9f69e7","deleted":false,"has_2fa":false,"id":"W012A3CDE","is_admin":true,"is_app_user":false,"is_bot":false,"is_owner":false,"is_primary_owner":false,"is_restricted":false,"is_ultra_restricted":false,"name":"spengler","profile":{"avatar_hash":"ge3b51ca72de","display_name":"spengler","display_name_normalized":"spengler","email":"spengler@ghostbusters.example.com","image_192":"https://.../avatar/e3b51ca72dee4ef87916ae2b9240df50.jpg","image_24":"https://.../avatar/e3b51ca72dee4ef87916ae2b9240df50.jpg","image_32":"https://.../avatar/e3b51ca72dee4ef87916ae2b9240df50.jpg","image_48":"https://.../avatar/e3b51ca72dee4ef87916ae2b9240df50.jpg","image_512":"https://.../avatar/e3b51ca72dee4ef87916ae2b9240df50.jpg","image_72":"https://.../avatar/e3b51ca72dee4ef87916ae2b9240df50.jpg","image_original":"https://.../avatar/e3b51ca72dee4ef87916ae2b9240df50.jpg","real_name":"Egon Spengler","real_name_normalized":"Egon Spengler","status_emoji":":books:","status_text":"Print is dead","team":"T012AB3C4"},"real_name":"Egon Spengler","team_id":"T012AB3C4","tz":"America/Los_Angeles","tz_label":"Pacific Daylight Time","tz_offset":-25200,"updated":1502138686}}"#
            )
        )
    }

    @Test
    func `the example of users.list reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts2.Users.Reply.List.self,
                #"{"cache_ts":1498777272,"members":[{"color":"9f69e7","deleted":false,"has_2fa":false,"id":"W012A3CDE","is_admin":true,"is_app_user":false,"is_bot":false,"is_owner":false,"is_primary_owner":false,"is_restricted":false,"is_ultra_restricted":false,"name":"spengler","profile":{"avatar_hash":"ge3b51ca72de","display_name":"spengler","display_name_normalized":"spengler","email":"spengler@ghostbusters.example.com","image_192":"https://.../avatar/e3b51ca72dee4ef87916ae2b9240df50.jpg","image_24":"https://.../avatar/e3b51ca72dee4ef87916ae2b9240df50.jpg","image_32":"https://.../avatar/e3b51ca72dee4ef87916ae2b9240df50.jpg","image_48":"https://.../avatar/e3b51ca72dee4ef87916ae2b9240df50.jpg","image_512":"https://.../avatar/e3b51ca72dee4ef87916ae2b9240df50.jpg","image_72":"https://.../avatar/e3b51ca72dee4ef87916ae2b9240df50.jpg","real_name":"Egon Spengler","real_name_normalized":"Egon Spengler","status_emoji":":books:","status_text":"Print is dead","team":"T012AB3C4"},"real_name":"spengler","team_id":"T012AB3C4","tz":"America/Los_Angeles","tz_label":"Pacific Daylight Time","tz_offset":-25200,"updated":1502138686},{"color":"9f69e7","deleted":false,"has_2fa":false,"id":"W07QCRPA4","is_admin":true,"is_bot":false,"is_owner":false,"is_primary_owner":false,"is_restricted":false,"is_ultra_restricted":false,"name":"glinda","profile":{"avatar_hash":"8fbdd10b41c6","display_name":"Glinda the Fairly Good","display_name_normalized":"Glinda the Fairly Good","email":"glenda@south.oz.coven","first_name":"Glinda","image_1024":"https://a.slack-edge.com...png","image_192":"https://a.slack-edge.com...png","image_24":"https://a.slack-edge.com...png","image_32":"https://a.slack-edge.com...png","image_48":"https://a.slack-edge.com...png","image_512":"https://a.slack-edge.com...png","image_72":"https://a.slack-edge.com...png","image_original":"https://a.slack-edge.com...png","last_name":"Southgood","phone":"","real_name":"Glinda Southgood","real_name_normalized":"Glinda Southgood","skype":"","title":"Glinda the Good"},"real_name":"Glinda Southgood","team_id":"T0G9PQBBK","tz":"America/Los_Angeles","tz_label":"Pacific Daylight Time","tz_offset":-25200,"updated":1480527098}],"ok":true,"response_metadata":{"next_cursor":"dXNlcjpVMEc5V0ZYTlo="}}"#
            )
        )
    }

    @Test
    func `the example of users.lookupByEmail reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts2.Users.Reply.LookupByEmail.self,
                #"{"ok":true,"user":{"color":"9f69e7","deleted":false,"has_2fa":false,"id":"W012A3CDE","is_admin":true,"is_app_user":false,"is_bot":false,"is_owner":false,"is_primary_owner":false,"is_restricted":false,"is_ultra_restricted":false,"name":"spengler","profile":{"avatar_hash":"ge3b51ca72de","display_name":"spengler","display_name_normalized":"spengler","email":"spengler@ghostbusters.example.com","image_192":"https://.../avatar/e3b51ca72dee4ef87916ae2b9240df50.jpg","image_24":"https://.../avatar/e3b51ca72dee4ef87916ae2b9240df50.jpg","image_32":"https://.../avatar/e3b51ca72dee4ef87916ae2b9240df50.jpg","image_48":"https://.../avatar/e3b51ca72dee4ef87916ae2b9240df50.jpg","image_512":"https://.../avatar/e3b51ca72dee4ef87916ae2b9240df50.jpg","image_72":"https://.../avatar/e3b51ca72dee4ef87916ae2b9240df50.jpg","real_name":"Egon Spengler","real_name_normalized":"Egon Spengler","status_emoji":":books:","status_text":"Print is dead","team":"T012AB3C4"},"real_name":"Egon Spengler","team_id":"T012AB3C4","tz":"America/Los_Angeles","tz_label":"Pacific Daylight Time","tz_offset":-25200,"updated":1502138686}}"#
            )
        )
    }

    @Test
    func `the example of users.profile.get reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts2.Users.Profile.Reply.Get.self,
                #"{"ok":true,"profile":{"avatar_hash":"ge3b51ca72de","display_name":"spengler","display_name_normalized":"spengler","email":"spengler@ghostbusters.example.com","image_192":"https://.../avatar/e3b51ca72dee4ef87916ae2b9240df50.jpg","image_24":"https://.../avatar/e3b51ca72dee4ef87916ae2b9240df50.jpg","image_32":"https://.../avatar/e3b51ca72dee4ef87916ae2b9240df50.jpg","image_48":"https://.../avatar/e3b51ca72dee4ef87916ae2b9240df50.jpg","image_512":"https://.../avatar/e3b51ca72dee4ef87916ae2b9240df50.jpg","image_72":"https://.../avatar/e3b51ca72dee4ef87916ae2b9240df50.jpg","image_original":"https://.../avatar/e3b51ca72dee4ef87916ae2b9240df50.jpg","real_name":"Egon Spengler","real_name_normalized":"Egon Spengler","status_emoji":":books:","status_expiration":0,"status_text":"Print is dead","team":"T012AB3C4"}}"#
            )
        )
    }

    @Test
    func `the example of users.profile.set reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts2.Users.Profile.Reply.Set.self,
                #"{"ok":true,"profile":{"avatar_hash":"ge3b51ca72de","display_name":"spengler","display_name_normalized":"spengler","email":"spengler@ghostbusters.example.com","image_192":"https://.../avatar/e3b51ca72dee4ef87916ae2b9240df50.jpg","image_24":"https://.../avatar/e3b51ca72dee4ef87916ae2b9240df50.jpg","image_32":"https://.../avatar/e3b51ca72dee4ef87916ae2b9240df50.jpg","image_48":"https://.../avatar/e3b51ca72dee4ef87916ae2b9240df50.jpg","image_512":"https://.../avatar/e3b51ca72dee4ef87916ae2b9240df50.jpg","image_72":"https://.../avatar/e3b51ca72dee4ef87916ae2b9240df50.jpg","real_name":"Egon Spengler","real_name_normalized":"Egon Spengler","status_emoji":":books:","status_expiration":0,"status_text":"Print is dead","team":"T012AB3C4"}}"#
            )
        )
    }

    @Test
    func `the example of users.setActive reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts2.Users.Reply.SetActive.self,
                #"{"ok":true}"#
            )
        )
    }

    @Test
    func `the example of users.setPhoto reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts2.Users.Reply.SetPhoto.self,
                #"{"ok":true}"#
            )
        )
    }

    @Test
    func `the example of users.setPresence reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts2.Users.Reply.SetPresence.self,
                #"{"ok":true}"#
            )
        )
    }

    @Test
    func `the example of views.open reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts2.Views.Reply.Open.self,
                #"{"ok":true,"view":{"app_id":"AA4928AQ","blocks":[{"block_id":"a_block_id","element":{"action_id":"an_action_id","type":"plain_text_input"},"label":{"emoji":true,"text":"A simple label","type":"plain_text"},"optional":false,"type":"input"}],"bot_id":"BA13894H","callback_id":"identify_your_modals","clear_on_close":false,"external_id":"","hash":"156772938.1827394","id":"VMHU10V25","notify_on_close":false,"private_metadata":"Shh it is a secret","root_view_id":"VMHU10V25","state":{"values":{}},"submit":{"text":"Create","type":"plain_text"},"team_id":"T8N4K1JN","title":{"text":"Quite a plain modal","type":"plain_text"},"type":"modal"}}"#
            )
        )
    }

    @Test
    func `the example of views.publish reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts2.Views.Reply.Publish.self,
                #"{"ok":true,"view":{"app_id":"AA4928AQ","blocks":[{"block_id":"2WGp9","text":{"text":"A simple section with some sample sentence.","type":"mrkdwn","verbatim":false},"type":"section"}],"bot_id":"BA13894H","callback_id":"identify_your_home_tab","clear_on_close":false,"close":null,"external_id":"","hash":"156772938.1827394","id":"VMHU10V25","notify_on_close":false,"previous_view_id":null,"private_metadata":"Shh it is a secret","root_view_id":"VMHU10V25","state":{"values":{}},"submit":null,"team_id":"T8N4K1JN","type":"home"}}"#
            )
        )
    }

    @Test
    func `the example of views.push reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts2.Views.Reply.Push.self,
                #"{"ok":true,"view":{"app_id":"AAD3351BQ","blocks":[{"block_id":"edit_details","element":{"action_id":"detail_input","type":"plain_text_input"},"label":{"text":"Edit details","type":"plain_text"},"type":"input"}],"bot_id":"BADF7A34H","callback_id":"view_4","clear_on_close":true,"close":{"emoji":true,"text":"Back","type":"plain_text"},"external_id":"","hash":"1569362015.55b5e41b","id":"VNM522E2U","notify_on_close":false,"previous_view_id":null,"private_metadata":"","root_view_id":"VNN729E3U","state":{"values":{}},"submit":{"emoji":true,"text":"Save","type":"plain_text"},"team_id":"T9M4RL1JM","title":{"emoji":true,"text":"Pushed Modal","type":"plain_text"},"type":"modal"}}"#
            )
        )
    }

    @Test
    func `the example of views.update reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts2.Views.Reply.Update.self,
                #"{"ok":true,"view":{"app_id":"AAD3351BQ","blocks":[{"accessory":{"action_id":"button_4","text":{"text":"Click me","type":"plain_text"},"type":"button"},"block_id":"s_block","text":{"emoji":true,"text":"I am but an updated modal","type":"plain_text"},"type":"section"}],"bot_id":"BADF7A34H","callback_id":"view_2","clear_on_close":true,"close":{"emoji":true,"text":"Close","type":"plain_text"},"external_id":"","hash":"1569262015.55b5e41b","id":"VNM522E2U","notify_on_close":false,"previous_view_id":null,"private_metadata":"","root_view_id":"VNN729E3U","state":{"values":{}},"submit":null,"team_id":"T9M4RL1JM","title":{"emoji":true,"text":"Updated Modal","type":"plain_text"},"type":"modal"}}"#
            )
        )
    }

    @Test
    func `the example of workflows.stepCompleted reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts3.Workflows.Reply.StepCompleted.self,
                #"{"ok":true}"#
            )
        )
    }

    @Test
    func `the example of workflows.stepFailed reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts3.Workflows.Reply.StepFailed.self,
                #"{"ok":true}"#
            )
        )
    }

    @Test
    func `the example of workflows.updateStep reads and writes back`() throws {
        #expect(
            try Self.roundTrips(
                SlackContracts3.Workflows.Reply.UpdateStep.self,
                #"{"ok":true}"#
            )
        )
    }
}
