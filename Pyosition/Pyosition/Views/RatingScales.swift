import SwiftUI

// Raw scores and averages intentionally use different color scales.
enum StatusScale {
    /// A signed label for a recorded or in-progress daily score.
    static func signedLabel(_ value: Int) -> String {
        value > 0 ? "+\(value)" : "\(value)"
    }

    static func rawColor(_ value: Int) -> Color {
        switch value {
        case 2: return .green
        case 1: return .green.opacity(0.6)
        case 0: return .gray
        case -1: return .orange
        case -2: return .red
        default: return .gray
        }
    }

    static func averageColor(_ value: Double) -> Color {
        switch value {
        case 1.5...2.0: return .green
        case 0.5..<1.5: return .mint
        case -0.5..<0.5: return .gray
        case -1.5..<(-0.5): return .orange
        default: return .red
        }
    }
}

enum ImportanceScale {
    static func color(_ value: Int) -> Color {
        switch value {
        case 3: return .orange
        case 2: return .green
        case 1: return .mint
        case 0: return .gray
        default: return .gray
        }
    }
}
