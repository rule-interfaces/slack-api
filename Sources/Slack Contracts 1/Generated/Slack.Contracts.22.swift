public import HTTP
public import HTTP_Router_Interface
public import Interface

extension SlackContracts1.Apps {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Event: Event.Interface, Sendable {
        public protocol Interface {
            var authorizations: SlackContracts1.Apps.Event.Authorizations { get }
        }
    }
}

extension SlackContracts1.Apps.Event: HTTP.Interface {}
