import CoreGraphics
import Foundation

public extension DetectedFace {
    func attributeLabel(_ keys: [String]) -> String? {
        for key in keys {
            if let value = attributes[key]?.value, !value.isEmpty { return value }
        }
        return nil
    }

    func attributeScore(_ keys: [String]) -> Float {
        for key in keys {
            guard let attr = attributes[key] else { continue }
            if let confidence = attr.confidence, let score = Float(confidence) { return score }
            if let score = Float(attr.value) { return score }
        }
        return 0
    }

    /// Prefer the engine field; fall back to attribute map keys used by JSON/video paths.
    var parsedLivenessScore: Float {
        if !livenessScore.isNaN { return livenessScore }
        return attributeScore(["Liveness2D", "liveness", "liveness2d"])
    }

    var faceQualityScore: Float { attributeScore(["FaceQuality", "ExpressionLevel", "face_quality"]) }

    var faceLuminance: Float {
        if luminance > 0 { return luminance }
        return attributeScore(["Luminance", "face_luminance"])
    }

    var faceOcclusion: Float { attributeScore(["Occlusion", "face_occlusion"]) }

    var ageValue: Int {
        let fromEngine = age
        if fromEngine > 0 { return fromEngine }
        return Int(attributeScore(["Age", "age"]))
    }

    var genderValue: Int {
        let label = (genderLabel.isEmpty ? attributeLabel(["Gender", "gender"]) : genderLabel)?.lowercased() ?? ""
        if label.contains("female") || label == "1" { return 1 }
        if label.contains("male") || label == "0" { return 0 }
        return Int(attributeScore(["Gender", "gender"]))
    }

    var deepfakeLabel: String? { attributeLabel(["Deepfake", "deepfake"]) }

    /// Android `FaceBoxParser.mouthOpenFromLandmarks` (68-point iBUG inner lip).
    static func mouthOpenFromLandmarks(landmarks: [CGPoint], faceHeight: CGFloat) -> Float {
        guard landmarks.count >= 67, faceHeight > 1 else { return 0 }
        let ux = landmarks[62].x, uy = landmarks[62].y
        let lx = landmarks[66].x, ly = landmarks[66].y
        let gap = hypot(lx - ux, ly - uy)
        return Float(min(1, gap / (faceHeight * 0.12)))
    }
}
