import SwiftUI

@main
struct RatingScalesChecks {
    static func main() {
        for (score, text) in [(Int.min, String(Int.min)), (-2, "-2"), (-1, "-1"), (0, "0"),
                              (1, "+1"), (2, "+2"), (Int.max, "+\(Int.max)")] {
            precondition(StatusScale.signedLabel(score) == text)
        }

        precondition(StatusScale.rawColor(-2) == .red)
        precondition(StatusScale.rawColor(-1) == .orange)
        precondition(StatusScale.rawColor(0) == .gray)
        precondition(StatusScale.rawColor(1) == Color.green.opacity(0.6))
        precondition(StatusScale.rawColor(2) == .green)
        precondition(StatusScale.rawColor(3) == .gray)

        precondition(StatusScale.averageColor(-2) == .red)
        precondition(StatusScale.averageColor(-1.5) == .orange)
        precondition(StatusScale.averageColor(-0.5) == .gray)
        precondition(StatusScale.averageColor(0.5) == .mint)
        precondition(StatusScale.averageColor(1.5) == .green)
        precondition(StatusScale.averageColor(2) == .green)
        precondition(StatusScale.averageColor(2.01) == .red)
        precondition(StatusScale.averageColor(.nan) == .red)

        precondition(ImportanceScale.color(-1) == .gray)
        precondition(ImportanceScale.color(0) == .gray)
        precondition(ImportanceScale.color(1) == .mint)
        precondition(ImportanceScale.color(2) == .green)
        precondition(ImportanceScale.color(3) == .orange)
        precondition(ImportanceScale.color(4) == .gray)
        print("Rating scale checks passed")
    }
}
