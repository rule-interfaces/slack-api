public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Slack_Types

extension SlackContracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Workflows: Workflows.Interface, Sendable {
        public protocol Interface {
            func stepCompleted(_ query: SlackContracts3.Workflows.Request.StepCompletedQuery) async throws(Slack.Failure) -> SlackContracts3.Workflows.Reply.StepCompleted
            func stepFailed(_ query: SlackContracts3.Workflows.Request.StepFailedQuery) async throws(Slack.Failure) -> SlackContracts3.Workflows.Reply.StepFailed
            func updateStep(_ query: SlackContracts3.Workflows.Request.UpdateStepQuery) async throws(Slack.Failure) -> SlackContracts3.Workflows.Reply.UpdateStep
        }
    }
}

extension SlackContracts3.Workflows: HTTP.Interface {}

extension SlackContracts3.Workflows.StepCompleted: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/workflows.stepCompleted"
        HTTP.Query.form(SlackContracts3.Workflows.Request.StepCompletedQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts3.Workflows.Reply.StepCompleted.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts3.Workflows.Reply.StepCompleted.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts3.Workflows.StepFailed: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/workflows.stepFailed"
        HTTP.Query.form(SlackContracts3.Workflows.Request.StepFailedQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts3.Workflows.Reply.StepFailed.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts3.Workflows.Reply.StepFailed.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts3.Workflows.UpdateStep: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/workflows.updateStep"
        HTTP.Query.form(SlackContracts3.Workflows.Request.UpdateStepQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<SlackContracts3.Workflows.Reply.UpdateStep.Codec>, Slack.Failure.Refusal> {
        .init(HTTP.Reply.JSON(SlackContracts3.Workflows.Reply.UpdateStep.coder), or: Slack.Failure.Refusal(withinSuccess: true))
    }
}

extension SlackContracts3.Workflows {
    public enum Request {}
}

extension SlackContracts3.Workflows.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct StepCompletedQuery: Hashable, Sendable, Form.Coded {
        public var workflowStepExecuteId: String
        public var outputs: String?

        public init(workflowStepExecuteId: String, outputs: String? = nil) {
            self.workflowStepExecuteId = workflowStepExecuteId
            self.outputs = outputs
        }
    }
}

extension SlackContracts3.Workflows.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct StepFailedQuery: Hashable, Sendable, Form.Coded {
        public var workflowStepExecuteId: String
        public var error: String

        public init(workflowStepExecuteId: String, error: String) {
            self.workflowStepExecuteId = workflowStepExecuteId
            self.error = error
        }
    }
}

extension SlackContracts3.Workflows.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateStepQuery: Hashable, Sendable, Form.Coded {
        public var workflowStepEditId: String
        public var inputs: String?
        public var outputs: String?
        public var stepName: String?
        public var stepImageUrl: String?

        public init(workflowStepEditId: String, inputs: String? = nil, outputs: String? = nil, stepName: String? = nil, stepImageUrl: String? = nil) {
            self.workflowStepEditId = workflowStepEditId
            self.inputs = inputs
            self.outputs = outputs
            self.stepName = stepName
            self.stepImageUrl = stepImageUrl
        }
    }
}

extension SlackContracts3.Workflows {
    public enum Reply {}
}

extension SlackContracts3.Workflows.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StepCompleted: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts3.Workflows.Reply.StepCompleted.Ok
        @Rest
        public var additional: [String: JSON]

        public init(additional: [String: JSON] = [:]) {
            self.additional = additional
            self.ok = .`true`
        }

        private init(ok: SlackContracts3.Workflows.Reply.StepCompleted.Ok, additional: [String: JSON]) {
            self.ok = ok
            self.additional = additional
        }
    }
}

extension SlackContracts3.Workflows.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StepFailed: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts3.Workflows.Reply.StepFailed.Ok
        @Rest
        public var additional: [String: JSON]

        public init(additional: [String: JSON] = [:]) {
            self.additional = additional
            self.ok = .`true`
        }

        private init(ok: SlackContracts3.Workflows.Reply.StepFailed.Ok, additional: [String: JSON]) {
            self.ok = ok
            self.additional = additional
        }
    }
}

extension SlackContracts3.Workflows.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateStep: Hashable, Sendable, JSON.Coded {
        public let ok: SlackContracts3.Workflows.Reply.UpdateStep.Ok
        @Rest
        public var additional: [String: JSON]

        public init(additional: [String: JSON] = [:]) {
            self.additional = additional
            self.ok = .`true`
        }

        private init(ok: SlackContracts3.Workflows.Reply.UpdateStep.Ok, additional: [String: JSON]) {
            self.ok = ok
            self.additional = additional
        }
    }
}

extension SlackContracts3.Workflows.Reply.StepCompleted.Ok {
    public static var coder: Slack.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(true) else { throw .typeMismatch(expected: "true", got: "another value") }
                return .`true`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(true) }
        )
    }
}

extension SlackContracts3.Workflows.Reply.StepCompleted {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts3.Workflows.Reply.StepFailed.Ok {
    public static var coder: Slack.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(true) else { throw .typeMismatch(expected: "true", got: "another value") }
                return .`true`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(true) }
        )
    }
}

extension SlackContracts3.Workflows.Reply.StepFailed {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension SlackContracts3.Workflows.Reply.UpdateStep.Ok {
    public static var coder: Slack.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(true) else { throw .typeMismatch(expected: "true", got: "another value") }
                return .`true`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(true) }
        )
    }
}

extension SlackContracts3.Workflows.Reply.UpdateStep {
    public enum Ok: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
