# slack-api

An unofficial interface for the Slack API. Not affiliated with or endorsed by Slack.

The Slack Web API, generated from the description Slack published.

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/slack-api", branch: "main")`
- `.product(name: "Slack", package: "slack-api")`
- `.product(name: "Slack HTTP Client", package: "slack-api")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Slack Test Support", package: "slack-api")`

Module `Async` here has the same name as the one of vapor/core; to use both, write:

`.product(name: "Async", package: "core", moduleAliases: ["Async": "VaporAsync"])`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `HTTP` here has the same name as the one of Zewo/zewo, and no alias is known to build both into one app.

Module `Path` here has the same name as the one of mxcl/path.swift; to use both, write:

`.product(name: "Path", package: "path.swift", moduleAliases: ["Path": "MXPath"])`

Module `Path` here has the same name as the one of mxcl/swift-sh, and no alias is known to build both into one app.

Module `Storage` here has the same name as the one of supabase/supabase-swift; to use both, write:

`.product(name: "Storage", package: "supabase-swift", moduleAliases: ["Storage": "SupabaseStorage"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `Slack` (library)
- `Slack HTTP Client` (library)
- `Slack Test Support` (library)

## Traits

- `HTTPClient`
- `Generator`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Operations

### `SlackContracts1.Admin.Apps`

- `approve(_:)`: `POST /api/admin.apps.approve`
- `restrict(_:)`: `POST /api/admin.apps.restrict`

### `SlackContracts1.Admin.Apps.Approved`

- `list(_:)`: `GET /api/admin.apps.approved.list`

### `SlackContracts1.Admin.Apps.Requests`

- `list(_:)`: `GET /api/admin.apps.requests.list`

### `SlackContracts1.Admin.Apps.Restricted`

- `list(_:)`: `GET /api/admin.apps.restricted.list`

### `SlackContracts1.Admin.Conversations`

- `archive(_:)`: `POST /api/admin.conversations.archive`
- `convertToPrivate(_:)`: `POST /api/admin.conversations.convertToPrivate`
- `create(_:)`: `POST /api/admin.conversations.create`
- `delete(_:)`: `POST /api/admin.conversations.delete`
- `disconnectShared(_:)`: `POST /api/admin.conversations.disconnectShared`
- `getConversationPrefs(_:)`: `GET /api/admin.conversations.getConversationPrefs`
- `getTeams(_:)`: `GET /api/admin.conversations.getTeams`
- `invite(_:)`: `POST /api/admin.conversations.invite`
- `rename(_:)`: `POST /api/admin.conversations.rename`
- `search(_:)`: `GET /api/admin.conversations.search`
- `setConversationPrefs(_:)`: `POST /api/admin.conversations.setConversationPrefs`
- `setTeams(_:)`: `POST /api/admin.conversations.setTeams`
- `unarchive(_:)`: `POST /api/admin.conversations.unarchive`

### `SlackContracts1.Admin.Conversations.Ekm`

- `listOriginalConnectedChannelInfo(_:)`: `GET /api/admin.conversations.ekm.listOriginalConnectedChannelInfo`

### `SlackContracts1.Admin.Conversations.RestrictAccess`

- `addGroup(_:)`: `POST /api/admin.conversations.restrictAccess.addGroup`
- `listGroups(_:)`: `GET /api/admin.conversations.restrictAccess.listGroups`
- `removeGroup(_:)`: `POST /api/admin.conversations.restrictAccess.removeGroup`

### `SlackContracts1.Admin.Emoji`

- `add(_:)`: `POST /api/admin.emoji.add`
- `addAlias(_:)`: `POST /api/admin.emoji.addAlias`
- `list(_:)`: `GET /api/admin.emoji.list`
- `remove(_:)`: `POST /api/admin.emoji.remove`
- `rename(_:)`: `POST /api/admin.emoji.rename`

### `SlackContracts1.Admin.InviteRequests`

- `approve(_:)`: `POST /api/admin.inviteRequests.approve`
- `deny(_:)`: `POST /api/admin.inviteRequests.deny`
- `list(_:)`: `GET /api/admin.inviteRequests.list`

### `SlackContracts1.Admin.InviteRequests.Approved`

- `list(_:)`: `GET /api/admin.inviteRequests.approved.list`

### `SlackContracts1.Admin.InviteRequests.Denied`

- `list(_:)`: `GET /api/admin.inviteRequests.denied.list`

### `SlackContracts1.Admin.Teams`

- `create(_:)`: `POST /api/admin.teams.create`
- `list(_:)`: `GET /api/admin.teams.list`

### `SlackContracts1.Admin.Teams.Admins`

- `list(_:)`: `GET /api/admin.teams.admins.list`

### `SlackContracts1.Admin.Teams.Owners`

- `list(_:)`: `GET /api/admin.teams.owners.list`

### `SlackContracts1.Admin.Teams.Settings`

- `info(_:)`: `GET /api/admin.teams.settings.info`
- `setDefaultChannels(_:)`: `POST /api/admin.teams.settings.setDefaultChannels`
- `setDescription(_:)`: `POST /api/admin.teams.settings.setDescription`
- `setDiscoverability(_:)`: `POST /api/admin.teams.settings.setDiscoverability`
- `setIcon(_:)`: `POST /api/admin.teams.settings.setIcon`
- `setName(_:)`: `POST /api/admin.teams.settings.setName`

### `SlackContracts1.Admin.Usergroups`

- `addChannels(_:)`: `POST /api/admin.usergroups.addChannels`
- `addTeams(_:)`: `POST /api/admin.usergroups.addTeams`
- `listChannels(_:)`: `GET /api/admin.usergroups.listChannels`
- `removeChannels(_:)`: `POST /api/admin.usergroups.removeChannels`

### `SlackContracts1.Admin.Users`

- `assign(_:)`: `POST /api/admin.users.assign`
- `invite(_:)`: `POST /api/admin.users.invite`
- `list(_:)`: `GET /api/admin.users.list`
- `remove(_:)`: `POST /api/admin.users.remove`
- `setAdmin(_:)`: `POST /api/admin.users.setAdmin`
- `setExpiration(_:)`: `POST /api/admin.users.setExpiration`
- `setOwner(_:)`: `POST /api/admin.users.setOwner`
- `setRegular(_:)`: `POST /api/admin.users.setRegular`

### `SlackContracts1.Admin.Users.Session`

- `invalidate(_:)`: `POST /api/admin.users.session.invalidate`
- `reset(_:)`: `POST /api/admin.users.session.reset`

### `SlackContracts1.Api`

- `test(_:)`: `GET /api/api.test`

### `SlackContracts1.Apps`

- `uninstall(_:)`: `GET /api/apps.uninstall`

### `SlackContracts1.Apps.Event.Authorizations`

- `list(_:)`: `GET /api/apps.event.authorizations.list`

### `SlackContracts1.Apps.Permissions`

- `info()`: `GET /api/apps.permissions.info`
- `request(_:)`: `GET /api/apps.permissions.request`

### `SlackContracts1.Apps.Permissions.Resources`

- `list(_:)`: `GET /api/apps.permissions.resources.list`

### `SlackContracts1.Apps.Permissions.Scopes`

- `list()`: `GET /api/apps.permissions.scopes.list`

### `SlackContracts1.Apps.Permissions.Users`

- `list(_:)`: `GET /api/apps.permissions.users.list`
- `request(_:)`: `GET /api/apps.permissions.users.request`

### `SlackContracts1.Auth`

- `revoke(_:)`: `GET /api/auth.revoke`
- `test()`: `GET /api/auth.test`

### `SlackContracts1.Bots`

- `info(_:)`: `GET /api/bots.info`

### `SlackContracts1.Calls`

- `add(_:)`: `POST /api/calls.add`
- `end(_:)`: `POST /api/calls.end`
- `info(_:)`: `GET /api/calls.info`
- `update(_:)`: `POST /api/calls.update`

### `SlackContracts1.Calls.Participants`

- `add(_:)`: `POST /api/calls.participants.add`
- `remove(_:)`: `POST /api/calls.participants.remove`

### `SlackContracts1.Chat`

- `delete(_:)`: `POST /api/chat.delete`
- `deleteScheduledMessage(_:)`: `POST /api/chat.deleteScheduledMessage`
- `getPermalink(_:)`: `GET /api/chat.getPermalink`
- `meMessage(_:)`: `POST /api/chat.meMessage`
- `postEphemeral(_:)`: `POST /api/chat.postEphemeral`
- `postMessage(_:)`: `POST /api/chat.postMessage`
- `scheduleMessage(_:)`: `POST /api/chat.scheduleMessage`
- `unfurl(_:)`: `POST /api/chat.unfurl`
- `update(_:)`: `POST /api/chat.update`

### `SlackContracts1.Chat.ScheduledMessages`

- `list(_:)`: `GET /api/chat.scheduledMessages.list`

### `SlackContracts2.Conversations`

- `archive(_:)`: `POST /api/conversations.archive`
- `close(_:)`: `POST /api/conversations.close`
- `create(_:)`: `POST /api/conversations.create`
- `history(_:)`: `GET /api/conversations.history`
- `info(_:)`: `GET /api/conversations.info`
- `invite(_:)`: `POST /api/conversations.invite`
- `join(_:)`: `POST /api/conversations.join`
- `kick(_:)`: `POST /api/conversations.kick`
- `leave(_:)`: `POST /api/conversations.leave`
- `list(_:)`: `GET /api/conversations.list`
- `mark(_:)`: `POST /api/conversations.mark`
- `members(_:)`: `GET /api/conversations.members`
- `open(_:)`: `POST /api/conversations.open`
- `rename(_:)`: `POST /api/conversations.rename`
- `replies(_:)`: `GET /api/conversations.replies`
- `setPurpose(_:)`: `POST /api/conversations.setPurpose`
- `setTopic(_:)`: `POST /api/conversations.setTopic`
- `unarchive(_:)`: `POST /api/conversations.unarchive`

### `SlackContracts2.Dialog`

- `open(_:)`: `GET /api/dialog.open`

### `SlackContracts2.Dnd`

- `endDnd()`: `POST /api/dnd.endDnd`
- `endSnooze()`: `POST /api/dnd.endSnooze`
- `info(_:)`: `GET /api/dnd.info`
- `setSnooze(_:)`: `POST /api/dnd.setSnooze`
- `teamInfo(_:)`: `GET /api/dnd.teamInfo`

### `SlackContracts2.Emoji`

- `list()`: `GET /api/emoji.list`

### `SlackContracts2.Files`

- `delete(_:)`: `POST /api/files.delete`
- `info(_:)`: `GET /api/files.info`
- `list(_:)`: `GET /api/files.list`
- `revokePublicURL(_:)`: `POST /api/files.revokePublicURL`
- `sharedPublicURL(_:)`: `POST /api/files.sharedPublicURL`
- `upload(_:)`: `POST /api/files.upload`

### `SlackContracts2.Files.Comments`

- `delete(_:)`: `POST /api/files.comments.delete`

### `SlackContracts2.Files.Remote`

- `add(_:)`: `POST /api/files.remote.add`
- `info(_:)`: `GET /api/files.remote.info`
- `list(_:)`: `GET /api/files.remote.list`
- `remove(_:)`: `POST /api/files.remote.remove`
- `share(_:)`: `GET /api/files.remote.share`
- `update(_:)`: `POST /api/files.remote.update`

### `SlackContracts2.Migration`

- `exchange(_:)`: `GET /api/migration.exchange`

### `SlackContracts2.Oauth`

- `access(_:)`: `GET /api/oauth.access`
- `token(_:)`: `GET /api/oauth.token`

### `SlackContracts2.Oauth.V2`

- `access(_:)`: `GET /api/oauth.v2.access`

### `SlackContracts2.Pins`

- `add(_:)`: `POST /api/pins.add`
- `list(_:)`: `GET /api/pins.list`
- `remove(_:)`: `POST /api/pins.remove`

### `SlackContracts2.Reactions`

- `add(_:)`: `POST /api/reactions.add`
- `get(_:)`: `GET /api/reactions.get`
- `list(_:)`: `GET /api/reactions.list`
- `remove(_:)`: `POST /api/reactions.remove`

### `SlackContracts2.Reminders`

- `add(_:)`: `POST /api/reminders.add`
- `complete(_:)`: `POST /api/reminders.complete`
- `delete(_:)`: `POST /api/reminders.delete`
- `info(_:)`: `GET /api/reminders.info`
- `list()`: `GET /api/reminders.list`

### `SlackContracts2.Rtm`

- `connect(_:)`: `GET /api/rtm.connect`

### `SlackContracts2.Search`

- `messages(_:)`: `GET /api/search.messages`

### `SlackContracts2.Stars`

- `add(_:)`: `POST /api/stars.add`
- `list(_:)`: `GET /api/stars.list`
- `remove(_:)`: `POST /api/stars.remove`

### `SlackContracts2.Team`

- `accessLogs(_:)`: `GET /api/team.accessLogs`
- `billableInfo(_:)`: `GET /api/team.billableInfo`
- `info(_:)`: `GET /api/team.info`
- `integrationLogs(_:)`: `GET /api/team.integrationLogs`

### `SlackContracts2.Team.Profile`

- `get(_:)`: `GET /api/team.profile.get`

### `SlackContracts2.Usergroups`

- `create(_:)`: `POST /api/usergroups.create`
- `disable(_:)`: `POST /api/usergroups.disable`
- `enable(_:)`: `POST /api/usergroups.enable`
- `list(_:)`: `GET /api/usergroups.list`
- `update(_:)`: `POST /api/usergroups.update`

### `SlackContracts2.Usergroups.Users`

- `list(_:)`: `GET /api/usergroups.users.list`
- `update(_:)`: `POST /api/usergroups.users.update`

### `SlackContracts2.Users`

- `conversations(_:)`: `GET /api/users.conversations`
- `deletePhoto()`: `POST /api/users.deletePhoto`
- `getPresence(_:)`: `GET /api/users.getPresence`
- `identity()`: `GET /api/users.identity`
- `info(_:)`: `GET /api/users.info`
- `list(_:)`: `GET /api/users.list`
- `lookupByEmail(_:)`: `GET /api/users.lookupByEmail`
- `setActive()`: `POST /api/users.setActive`
- `setPhoto(_:)`: `POST /api/users.setPhoto`
- `setPresence(_:)`: `POST /api/users.setPresence`

### `SlackContracts2.Users.Profile`

- `get(_:)`: `GET /api/users.profile.get`
- `set(_:)`: `POST /api/users.profile.set`

### `SlackContracts2.Views`

- `open(_:)`: `GET /api/views.open`
- `publish(_:)`: `GET /api/views.publish`
- `push(_:)`: `GET /api/views.push`
- `update(_:)`: `GET /api/views.update`

### `SlackContracts3.Workflows`

- `stepCompleted(_:)`: `GET /api/workflows.stepCompleted`
- `stepFailed(_:)`: `GET /api/workflows.stepFailed`
- `updateStep(_:)`: `GET /api/workflows.updateStep`

## Laws

- `Slack.API.Laws.reads(_:)`

## Left out

- Every method that Slack added after October 2020: the description is the one Slack published then, in a repository it has since archived ([slackapi/slack-api-specs](https://github.com/slackapi/slack-api-specs), commit dfea73e06, MIT). Fields may differ from what Slack sends today, and no call to the live API was made to check them.
- The Events API, Socket Mode, incoming webhooks and the check of a request's signature.
- `blocks`, `attachments` and `view` are the text that Slack takes: a JSON document that the caller writes.
- Where the description and its own examples disagree, the field is optional or holds any JSON value (`Tests/Fixtures/profile.json`). Other fields that the description calls required were not checked against Slack.

## Notice

The description in `Tests/Fixtures/openapi.json` keeps its own licence, MIT (`Tests/Fixtures/LICENSE-MIT`, with `Tests/Fixtures/NOTICE.md`). Our AGPL and commercial licence cover only what we add. Slack is a trademark of Slack Technologies, LLC; the name says which API the package calls.
