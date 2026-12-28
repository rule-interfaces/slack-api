#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Slack_Contracts_3
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("SlackContracts3.Workflows.StepCompleted.route", expected: 3) { Benchmark.consume(SlackContracts3.Workflows.StepCompleted.route) }
            Self.record("SlackContracts3.Workflows.StepFailed.route", expected: 3) { Benchmark.consume(SlackContracts3.Workflows.StepFailed.route) }
            Self.record("SlackContracts3.Workflows.UpdateStep.route", expected: 3) { Benchmark.consume(SlackContracts3.Workflows.UpdateStep.route) }
        }
    }
#endif
