public import Slack_Types

extension Slack {
    public struct Path: Sendable {
        package let contract: SlackContracts.API

        public init(_ api: SlackContracts.API) { contract = api }
    }
}
