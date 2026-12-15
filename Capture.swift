import Foundation
import CoreGraphics
import SwiftUI

struct Segment: Codable {
    let kind: String
    let points: [[Double]]
}
struct Sample: Codable {
    let style: String
    let width: Int
    let height: Int
    let radius: Double
    let path: [Segment]
}
func xy(_ p: CGPoint) -> [Double] { [Double(p.x), Double(p.y)] }
func capture(width: Int, height: Int, radius: Double, style: RoundedCornerStyle) -> [Segment] {
    var output: [Segment] = []
    let rect = CGRect(x: 0, y: 0, width: CGFloat(width), height: CGFloat(height))
    RoundedRectangle(cornerRadius: CGFloat(radius), style: style).path(in: rect).forEach { element in
        switch element {
        case .move(to: let end): output.append(.init(kind: "M", points: [xy(end)]))
        case .line(to: let end): output.append(.init(kind: "L", points: [xy(end)]))
        case .quadCurve(to: let end, control: let c): output.append(.init(kind: "Q", points: [xy(c), xy(end)]))
        case .curve(to: let end, control1: let a, control2: let b): output.append(.init(kind: "C", points: [xy(a), xy(b), xy(end)]))
        case .closeSubpath: output.append(.init(kind: "Z", points: []))
        @unknown default: fatalError("Unknown SwiftUI path element")
        }
    }
    precondition(output.first?.kind == "M" && output.last?.kind == "Z")
    return output
}
let sizes = [(16, 16), (64, 64), (256, 256), (64, 128), (128, 64), (32, 256), (256, 32), (128, 256)]
let fractions = [0.0, 0.015625, 0.0625, 0.125, 0.25, 0.375, 0.499, 0.5, 0.75, 1.0]
var samples: [Sample] = []
for (name, style) in [("continuous", RoundedCornerStyle.continuous), ("circular", .circular)] {
    for (width, height) in sizes {
        for fraction in fractions {
            let radius = Double(min(width, height)) * fraction
            samples.append(.init(style: name, width: width, height: height, radius: radius,
                path: capture(width: width, height: height, radius: radius, style: style)))
        }
    }
}
let encoder = JSONEncoder()
encoder.outputFormatting = [.prettyPrinted, .sortedKeys]
var data = try encoder.encode(samples)
data.append(10)
FileHandle.standardOutput.write(data)
