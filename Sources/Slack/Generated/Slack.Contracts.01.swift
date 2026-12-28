public import HTTP
public import HTTP_Router_Interface
public import Interface
public import Slack_Contracts_1
public import Slack_Contracts_2
public import Slack_Contracts_3

extension SlackContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var admin: SlackContracts1.Admin { get }
            var api: SlackContracts1.Api { get }
            var apps: SlackContracts1.Apps { get }
            var auth: SlackContracts1.Auth { get }
            var bots: SlackContracts1.Bots { get }
            var calls: SlackContracts1.Calls { get }
            var chat: SlackContracts1.Chat { get }
            var conversations: SlackContracts2.Conversations { get }
            var dialog: SlackContracts2.Dialog { get }
            var dnd: SlackContracts2.Dnd { get }
            var emoji: SlackContracts2.Emoji { get }
            var files: SlackContracts2.Files { get }
            var migration: SlackContracts2.Migration { get }
            var oauth: SlackContracts2.Oauth { get }
            var pins: SlackContracts2.Pins { get }
            var reactions: SlackContracts2.Reactions { get }
            var reminders: SlackContracts2.Reminders { get }
            var rtm: SlackContracts2.Rtm { get }
            var search: SlackContracts2.Search { get }
            var stars: SlackContracts2.Stars { get }
            var team: SlackContracts2.Team { get }
            var usergroups: SlackContracts2.Usergroups { get }
            var users: SlackContracts2.Users { get }
            var views: SlackContracts2.Views { get }
            var workflows: SlackContracts3.Workflows { get }
        }
    }
}

extension SlackContracts.API: HTTP.Interface {}

extension SlackContracts.API {
    public typealias Admin = SlackContracts1.Admin
}

extension SlackContracts.API {
    public typealias Api = SlackContracts1.Api
}

extension SlackContracts.API {
    public typealias Apps = SlackContracts1.Apps
}

extension SlackContracts.API {
    public typealias Auth = SlackContracts1.Auth
}

extension SlackContracts.API {
    public typealias Bots = SlackContracts1.Bots
}

extension SlackContracts.API {
    public typealias Calls = SlackContracts1.Calls
}

extension SlackContracts.API {
    public typealias Chat = SlackContracts1.Chat
}

extension SlackContracts.API {
    public typealias Conversations = SlackContracts2.Conversations
}

extension SlackContracts.API {
    public typealias Dialog = SlackContracts2.Dialog
}

extension SlackContracts.API {
    public typealias Dnd = SlackContracts2.Dnd
}

extension SlackContracts.API {
    public typealias Emoji = SlackContracts2.Emoji
}

extension SlackContracts.API {
    public typealias Files = SlackContracts2.Files
}

extension SlackContracts.API {
    public typealias Migration = SlackContracts2.Migration
}

extension SlackContracts.API {
    public typealias Oauth = SlackContracts2.Oauth
}

extension SlackContracts.API {
    public typealias Pins = SlackContracts2.Pins
}

extension SlackContracts.API {
    public typealias Reactions = SlackContracts2.Reactions
}

extension SlackContracts.API {
    public typealias Reminders = SlackContracts2.Reminders
}

extension SlackContracts.API {
    public typealias Rtm = SlackContracts2.Rtm
}

extension SlackContracts.API {
    public typealias Search = SlackContracts2.Search
}

extension SlackContracts.API {
    public typealias Stars = SlackContracts2.Stars
}

extension SlackContracts.API {
    public typealias Team = SlackContracts2.Team
}

extension SlackContracts.API {
    public typealias Usergroups = SlackContracts2.Usergroups
}

extension SlackContracts.API {
    public typealias Users = SlackContracts2.Users
}

extension SlackContracts.API {
    public typealias Views = SlackContracts2.Views
}

extension SlackContracts.API {
    public typealias Workflows = SlackContracts3.Workflows
}
