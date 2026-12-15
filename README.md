# SwiftUI corner geometry check

This independent experiment records the path exposed by Apple's public SwiftUI `RoundedRectangle(cornerRadius:style:).path(in:)` API on the GitHub-hosted macOS 15 arm64 image. It uses synthetic rectangles, varied aspect ratios and radius fractions, including zero and saturation cases. The circular style is an experimental control, not a G2 target.

Run with `xcrun --sdk macosx swiftc Capture.swift -o capture && ./capture`. Points are in the native coordinate system. Segment commands M/L/Q/C/Z use SVG parameter order; the JSON retains the untransformed binary64 coordinates in their round-trip decimal representation. The job reports SHA-256 digests and the OS, platform, SDK, compiler and source revision. Capturing a native path is not a guarantee of G2, or a claim that other Apple platforms or versions render the same path.

[Apple's documented continuous rounded-corner style](https://developer.apple.com/documentation/swiftui/roundedcornerstyle/continuous) is the API reference; this is neither an official Apple benchmark nor a reproduction of implementation source.
