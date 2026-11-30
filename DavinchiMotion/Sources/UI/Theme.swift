import SwiftUI

enum Theme {
    static let background = Color(red: 0.05, green: 0.05, blue: 0.065)
    static let panel = Color(red: 0.085, green: 0.088, blue: 0.105)
    static let raised = Color(red: 0.14, green: 0.145, blue: 0.17)
    static let raisedHigh = Color(red: 0.2, green: 0.205, blue: 0.235)
    static let accent = Color(red: 1.0, green: 0.42, blue: 0.21)
    /// Keyframes are white, and turn blue when selected.
    static let keyframe = Color.white
    static let keySelected = Color(red: 0.27, green: 0.58, blue: 1.0)

    static let panelSpring = Animation.spring(response: 0.34, dampingFraction: 0.86)
}

/// Buttons shrink slightly while pressed, which makes taps feel responsive.
struct PressableStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .scaleEffect(configuration.isPressed ? 0.93 : 1)
            .opacity(configuration.isPressed ? 0.85 : 1)
            .animation(.spring(response: 0.22, dampingFraction: 0.7), value: configuration.isPressed)
    }
}

extension LayerKind {
    var icon: String {
        switch self {
        case .video: return "film"
        case .image: return "photo"
        case .text: return "textformat"
        case .shape: return "square.on.circle"
        case .drawing: return "scribble"
        case .vector: return "point.topleft.down.curvedto.point.bottomright.up"
        }
    }

    var tint: Color {
        switch self {
        case .video: return Color(red: 0.27, green: 0.52, blue: 0.95)
        case .image: return Color(red: 0.2, green: 0.68, blue: 0.5)
        case .text: return Color(red: 0.6, green: 0.42, blue: 0.95)
        case .shape: return Color(red: 0.92, green: 0.38, blue: 0.6)
        case .drawing: return Color(red: 0.95, green: 0.62, blue: 0.2)
        case .vector: return Color(red: 0.16, green: 0.72, blue: 0.78)
        }
    }
}

extension RGBA {
    var swiftUIColor: Color { Color(uiColor: uiColor) }
}

enum Timecode {
    /// mm:ss.ff where ff is the frame number within the second.
    static func string(_ seconds: Double, fps: Int) -> String {
        let total = max(0, seconds.isFinite ? seconds : 0)
        let minutes = Int(total) / 60
        let secs = Int(total) % 60
        let frame = Int(((total - floor(total)) * Double(fps)).rounded(.down))
        return String(format: "%02d:%02d.%02d", minutes, secs, frame)
    }

    static func short(_ seconds: Double) -> String {
        let total = Int(max(0, seconds.isFinite ? seconds : 0).rounded())
        return String(format: "%d:%02d", total / 60, total % 60)
    }
}
