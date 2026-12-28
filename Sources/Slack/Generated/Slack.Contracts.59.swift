public import Slack_Contracts_3
public import Slack_Types

extension Slack.Path {
    public struct Workflows: Sendable {
        package let contract: SlackContracts.API
    }
}

extension Slack.Path {
    public var workflows: Slack.Path.Workflows { .init(contract: contract) }
}

extension Slack.Path.Workflows {
    public func stepCompleted(workflowStepExecuteId: String, outputs: String? = nil) async throws(Slack.Failure) -> SlackContracts3.Workflows.Reply.StepCompleted {
        try await self.contract.workflows.stepCompleted(SlackContracts3.Workflows.Request.StepCompletedQuery(workflowStepExecuteId: workflowStepExecuteId, outputs: outputs))
    }

    public func stepFailed(workflowStepExecuteId: String, error: String) async throws(Slack.Failure) -> SlackContracts3.Workflows.Reply.StepFailed {
        try await self.contract.workflows.stepFailed(SlackContracts3.Workflows.Request.StepFailedQuery(workflowStepExecuteId: workflowStepExecuteId, error: error))
    }

    public func updateStep(
        workflowStepEditId: String,
        inputs: String? = nil,
        outputs: String? = nil,
        stepName: String? = nil,
        stepImageUrl: String? = nil
    ) async throws(Slack.Failure) -> SlackContracts3.Workflows.Reply.UpdateStep {
        try await self.contract.workflows.updateStep(
            SlackContracts3.Workflows.Request.UpdateStepQuery(workflowStepEditId: workflowStepEditId, inputs: inputs, outputs: outputs, stepName: stepName, stepImageUrl: stepImageUrl)
        )
    }
}
