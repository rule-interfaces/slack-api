public import Slack

extension Slack.API {
    public enum Laws {}
}

extension Slack.API.Laws {
    public static func reads(_ call: Slack.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Slack.API.router)
    }
}
