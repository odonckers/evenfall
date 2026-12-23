import Testing
@testable import Evenfall

@Test func reflectionVisitsEveryPromptBeforeReturningHome() {
    let steps: [ReflectionStep] = [
        .welcome, .prompt(.gratitude), .prompt(.anticipation), .prompt(.effort), .closed, .welcome
    ]
    for (step, expected) in zip(steps, steps.dropFirst()) {
        #expect(step.next == expected)
    }
}
