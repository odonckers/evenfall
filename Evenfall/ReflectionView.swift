import SwiftUI

struct ReflectionView: View {
    @State private var step = ReflectionStep.welcome
    private let gold = Color(red: 234 / 255, green: 208 / 255, blue: 164 / 255)

    var body: some View {
        GeometryReader { geometry in
            ScrollView {
                VStack(spacing: 32) {
                    Spacer(minLength: 0)
                    Horizon()
                        .stroke(gold, style: StrokeStyle(lineWidth: 3, lineCap: .round))
                        .frame(width: 112, height: 66)
                        .accessibilityHidden(true)
                    VStack(spacing: 16) {
                        Text(title)
                            .font(.system(.largeTitle, design: .serif, weight: .medium))
                            .foregroundStyle(Color(red: 0.95, green: 0.93, blue: 0.89))
                            .accessibilityAddTraits(.isHeader)
                        Text(subtitle)
                            .foregroundStyle(.secondary)
                    }
                    Spacer(minLength: 0)
                    controls
                }
                .multilineTextAlignment(.center)
                .padding(28)
                .frame(maxWidth: 460)
                .frame(maxWidth: .infinity, minHeight: geometry.size.height)
            }
            .scrollBounceBehavior(.basedOnSize)
            .id(step)
        }
        .background(.black)
    }

    private var title: String {
        switch step {
        case .welcome: "Evenfall"
        case .prompt(let prompt): prompt.question
        case .closed: "Good night."
        }
    }

    private var subtitle: String {
        switch step {
        case .welcome: "Leave today here."
        case .prompt: "Take a moment to yourself, or skip this question."
        case .closed: "The rest can wait until tomorrow."
        }
    }

    private var controls: some View {
        VStack(spacing: 14) {
            Button {
                step = step.next
            } label: {
                Text(action)
                    .font(.headline)
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(.borderedProminent)
            .controlSize(.extraLarge)
            .tint(gold)
            .foregroundStyle(.black)

            if case .prompt = step {
                Button("End reflection") {
                    step = .closed
                }
                .tint(gold)
                .frame(minHeight: 44)
            } else {
                Text("Preview · Nothing is recorded or saved.")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            }
        }
    }

    private var action: String {
        switch step {
        case .welcome: "Begin reflection"
        case .prompt(.effort): "Close my day"
        case .prompt: "Next question"
        case .closed: "Return home"
        }
    }
}

private struct Horizon: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        let horizon = rect.height * 0.6
        path.addArc(
            center: CGPoint(x: rect.midX, y: horizon),
            radius: rect.width * 0.31,
            startAngle: .degrees(180),
            endAngle: .zero,
            clockwise: false
        )
        for (index, inset) in [0.0, 0.16, 0.34].enumerated() {
            let y = horizon + CGFloat(index) * rect.height * 0.2
            path.move(to: CGPoint(x: rect.width * inset, y: y))
            path.addLine(to: CGPoint(x: rect.width * (1 - inset), y: y))
        }
        return path
    }
}

#Preview {
    ReflectionView()
        .preferredColorScheme(.dark)
}
