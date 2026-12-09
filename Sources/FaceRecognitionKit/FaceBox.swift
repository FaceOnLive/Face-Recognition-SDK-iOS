import CoreGraphics
import Foundation

/// One detected face with every attribute the engine or JSON parser returned.
public struct DetectedFace {
    public let faceId: Int
    public let box: CGRect
    public let confidence: Float
    public let livenessScore: Float
    public let livenessLabel: String
    public let faceQuality: Float
    public let qualityLabel: String
    public let yaw: Float
    public let roll: Float
    public let pitch: Float
    public let age: Int
    public let genderLabel: String
    public let emotionLabel: String
    public let maskLabel: String
    public let smile: Float
    public let mouthOpened: Float
    public let leftEyeClosed: Float
    public let rightEyeClosed: Float
    public let eyesLeftLabel: String
    public let eyesRightLabel: String
    public let landmarks: [CGPoint]
    public let attributes: [String: FaceAttribute]
    public let luminance: Float
    public let source: FaceEngineFace?

    public var landmarkCount: Int { landmarks.count }
    public var width: CGFloat { box.width }
    public var height: CGFloat { box.height }
    public var boxRect: CGRect { box }
    public var region: CGRect { box }

    public init(
        faceId: Int,
        region: CGRect,
        attributes: [String: FaceAttribute],
        yaw: Double,
        pitch: Double,
        roll: Double,
        landmarkCount: Int,
        landmarks: [CGPoint],
        luminance: Float = 0,
        confidence: Float = 0,
        livenessScore: Float = .nan,
        livenessLabel: String = "",
        faceQuality: Float = .nan
    ) {
        self.faceId = faceId
        self.box = region
        self.confidence = confidence
        self.livenessScore = livenessScore
        self.livenessLabel = livenessLabel
        self.faceQuality = faceQuality
        self.qualityLabel = ""
        self.yaw = Float(yaw)
        self.roll = Float(roll)
        self.pitch = Float(pitch)
        self.age = 0
        self.genderLabel = ""
        self.emotionLabel = ""
        self.maskLabel = ""
        self.smile = .nan
        self.mouthOpened = .nan
        self.leftEyeClosed = 0
        self.rightEyeClosed = 0
        self.eyesLeftLabel = ""
        self.eyesRightLabel = ""
        self.landmarks = landmarks
        self.attributes = attributes
        self.luminance = luminance
        self.source = nil
    }

    public init(_ face: FaceEngineFace) {
        box = face.bounds
        confidence = face.confidence
        livenessScore = face.livenessScore
        if face.livenessScore.isNaN {
            livenessLabel = ""
        } else {
            livenessLabel = face.livenessScore > FaceRecognitionSDK.liveness_THRESHOLD() ? "Live" : "Fake"
        }
        faceQuality = face.faceQuality.isNaN ? face.confidence : face.faceQuality
        qualityLabel = ""
        yaw = face.yaw.isNaN ? 0 : face.yaw
        roll = face.roll.isNaN ? 0 : face.roll
        pitch = face.pitch.isNaN ? 0 : face.pitch
        // Engine uses -1 when age/gender were not estimated.
        age = face.age > 0 ? Int(face.age) : 0
        genderLabel = face.genderLabel ?? ""
        if face.smile.isNaN {
            emotionLabel = ""
            smile = .nan
        } else {
            smile = face.smile
            emotionLabel = face.smile >= 0.5 ? "Smiling" : "Neutral"
        }
        maskLabel = ""
        mouthOpened = face.mouthOpen
        if face.eyesOpen.isNaN {
            leftEyeClosed = 0
            rightEyeClosed = 0
            eyesLeftLabel = ""
            eyesRightLabel = ""
        } else {
            let closed = 1 - face.eyesOpen
            leftEyeClosed = closed
            rightEyeClosed = closed
            let label = face.eyesOpen >= 0.5 ? "Open" : "Closed"
            eyesLeftLabel = label
            eyesRightLabel = label
        }
        landmarks = DetectedFace.points(face.points)
        attributes = [:]
        faceId = 0
        luminance = 0
        source = face
    }

    public func mergingAttributes(_ extra: [String: FaceAttribute]) -> DetectedFace {
        var merged = attributes
        for (key, value) in extra where merged[key] == nil {
            merged[key] = value
        }
        return DetectedFace(
            faceId: faceId,
            region: box,
            attributes: merged,
            yaw: Double(yaw),
            pitch: Double(pitch),
            roll: Double(roll),
            landmarkCount: landmarkCount,
            landmarks: landmarks,
            luminance: luminance,
            confidence: confidence,
            livenessScore: livenessScore,
            livenessLabel: livenessLabel,
            faceQuality: faceQuality
        )
    }

    private static func points(_ raw: [NSNumber]) -> [CGPoint] {
        var out: [CGPoint] = []
        var i = 0
        while i + 1 < raw.count {
            out.append(CGPoint(x: CGFloat(truncating: raw[i]), y: CGFloat(truncating: raw[i + 1])))
            i += 2
        }
        return out
    }
}

/// Which estimators to run. Fewer flags means a faster frame.
public struct FaceDetectionParam {
    public var liveness = false
    public var quality = false
    public var pose = true
    public var landmarks = true
    public var ageGender = false
    public var eyes = false
    public var expression = false
    public var mask = false
    public var glasses = false

    public init() {}

    public static func allAttributes() -> FaceDetectionParam {
        var p = FaceDetectionParam()
        p.liveness = true
        p.quality = true
        p.ageGender = true
        p.eyes = true
        p.expression = true
        p.mask = true
        p.glasses = true
        return p
    }

    public func options() -> FaceRecognitionDetectOptions {
        let options = FaceRecognitionDetectOptions()
        options.liveness = liveness
        options.quality = quality
        options.pose = pose
        options.ageGender = ageGender
        options.eyes = eyes
        options.expression = expression
        options.points = landmarks
        return options
    }
}