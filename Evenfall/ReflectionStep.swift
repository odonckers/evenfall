enum ReflectionPrompt: Hashable {
    case gratitude
    case anticipation
    case effort

    var question: String {
        switch self {
        case .gratitude: "What felt good today or this week?"
        case .anticipation: "What are you looking forward to?"
        case .effort: "What did you do even though it was hard to start?"
        }
    }
}

enum ReflectionStep: Hashable {
    case welcome
    case prompt(ReflectionPrompt)
    case closed

    var next: Self {
        switch self {
        case .welcome: .prompt(.gratitude)
        case .prompt(.gratitude): .prompt(.anticipation)
        case .prompt(.anticipation): .prompt(.effort)
        case .prompt(.effort): .closed
        case .closed: .welcome
        }
    }
}
