public import HTTP
public import HTTP_Router_Interface
public import Interface

extension SlackContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Admin: Admin.Interface, Sendable {
        public protocol Interface {
            var apps: SlackContracts1.Admin.Apps { get }
            var conversations: SlackContracts1.Admin.Conversations { get }
            var emoji: SlackContracts1.Admin.Emoji { get }
            var inviteRequests: SlackContracts1.Admin.InviteRequests { get }
            var teams: SlackContracts1.Admin.Teams { get }
            var usergroups: SlackContracts1.Admin.Usergroups { get }
            var users: SlackContracts1.Admin.Users { get }
        }
    }
}

extension SlackContracts1.Admin: HTTP.Interface {}
