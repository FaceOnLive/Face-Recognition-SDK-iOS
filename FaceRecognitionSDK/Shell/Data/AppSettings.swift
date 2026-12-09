import FaceRecognitionKit
import Foundation

/// Persisted demo settings. Match and liveness defaults are the engine's operating points:
/// 0.80 for identity verification, live when the liveness score is at or above 0.5.
enum AppSettings {

    static let defaultThreshold: Float = 0.80
    static let minThreshold: Float = 0.70
    static let maxThreshold: Float = 0.90

    static let defaultLiveness: Float = 0.50
    static let defaultAngle: Float = 20

    private static let defaults = UserDefaults.standard
    private static let keyThreshold = "similarityThreshold"
    private static let keyLivenessOn = "liveness"
    private static let keyLivenessThreshold = "liveness_threshold"
    private static let keyYaw = "yaw"
    private static let keyRoll = "roll"
    private static let keyPitch = "pitch"
    private static let keyAuto = "auto_capture"
    private static let keySkipReview = "skip_review"
    private static let keySchema = "schema"
    private static let schema = 5

    /// Moves old installs onto the current defaults once.
    static func migrateIfNeeded() {
        guard defaults.integer(forKey: keySchema) < schema else { return }
        defaults.set(defaultThreshold, forKey: keyThreshold)
        defaults.set(defaultLiveness, forKey: keyLivenessThreshold)
        defaults.set(defaultAngle, forKey: keyYaw)
        defaults.set(defaultAngle, forKey: keyRoll)
        defaults.set(defaultAngle, forKey: keyPitch)
        defaults.set(false, forKey: keyLivenessOn)
        defaults.set(schema, forKey: keySchema)
    }

    /// Every threshold the library checks against, read from these settings.
    static var limits: FaceLimits {
        FaceLimits(match: threshold, liveness: livenessThreshold, yaw: yaw, roll: roll, pitch: pitch)
    }

    static var threshold: Float {
        get { clampThreshold(float(keyThreshold, defaultThreshold)) }
        set { defaults.set(clampThreshold(newValue), forKey: keyThreshold) }
    }

    static func clampThreshold(_ value: Float) -> Float {
        (min(max(value, minThreshold), maxThreshold) * 100).rounded() / 100
    }

    static var livenessOn: Bool {
        get { defaults.object(forKey: keyLivenessOn) as? Bool ?? false }
        set { defaults.set(newValue, forKey: keyLivenessOn) }
    }

    static var livenessThreshold: Float {
        get { unit(keyLivenessThreshold, defaultLiveness) }
        set { defaults.set(min(max(newValue, 0), 1), forKey: keyLivenessThreshold) }
    }

    static var yaw: Float {
        get { angle(keyYaw) }
        set { defaults.set(min(max(newValue, 0), 90), forKey: keyYaw) }
    }

    static var roll: Float {
        get { angle(keyRoll) }
        set { defaults.set(min(max(newValue, 0), 90), forKey: keyRoll) }
    }

    static var pitch: Float {
        get { angle(keyPitch) }
        set { defaults.set(min(max(newValue, 0), 90), forKey: keyPitch) }
    }

    static var autoCapture: Bool {
        get { defaults.bool(forKey: keyAuto) }
        set { defaults.set(newValue, forKey: keyAuto) }
    }

    /// Skip the post-capture review when every check passes. Off by default: the review is
    /// where the SDK is seen refusing a bad capture, which is worth showing a customer.
    static var skipReview: Bool {
        get { defaults.bool(forKey: keySkipReview) }
        set { defaults.set(newValue, forKey: keySkipReview) }
    }

    static func reset() {
        threshold = defaultThreshold
        livenessOn = false
        livenessThreshold = defaultLiveness
        yaw = defaultAngle
        roll = defaultAngle
        pitch = defaultAngle
    }

    private static func float(_ key: String, _ fallback: Float) -> Float {
        defaults.object(forKey: key) == nil ? fallback : defaults.float(forKey: key)
    }

    private static func unit(_ key: String, _ fallback: Float) -> Float {
        min(max(float(key, fallback), 0), 1)
    }

    private static func angle(_ key: String) -> Float {
        min(max(float(key, defaultAngle), 0), 90)
    }
}

/// The license key compiled into the demo. Tied to bundle id `com.facesdk.facerecognition.app`.
enum BuiltInLicense {
    static let key =
        "RlBMMQMAAQCd+CqYay5J86rHPfMTAgAAbJDBjbuHhPNXd7L53yOiGMuX58d7OaA6N229HXiawMEou7IuhT9NdlZGR3cgPGkKiKPWjB5t2Bn564BTGxDZOgiklssrWz39CKTk1gE61psFOhBFVx+1wf0fWC+JXZ2RV6sA9A7m7rfhdFfqOnlHTc9n2QtxPQPw+M5jJpjreF/k5Ya9ZnFJ2kDetbqPQF9cbOrceTmc1OxveKIbNGx0+v3I+G/qmf/73QYlgnwzmBymxd62TGNKvcQBOSBv6Eelb2KeQOjVeWohiWYAYs4dCOYrYozdSESDhppCs/Q2Ze8aaMDDnkk/CkcTXyehM3A+Lr9YUVpJzEUFJtRJvkrfOVcLkzpezwEE0zOCgT6/pOkrCqF2m5twh3Ul/4J92zs4foYD0BHDkVFeiuuJtnWLVzAOx+kHjpDjssa0eflX3/KDa3BQEXnMzbiC5HMCkUw+Vq9gltdFzPmrKsEwnOO0vRb7n632ztQtLytoUJEF4z8CPJimT94TAEZlpAIZDqCMYxMm3Rr8qpsw49lFehteysltafRwpZfcIWiS3qChBeCU2DqysOZNeLMWWUvThOh6fxGhxb5yWJweDZbpCYmR0u1QHulocPfmfa7KS6wMYypLA9OveUuNu6q4qs1p5WDP7myoi3Dh9TS/yxwcZaIMqDpMCqEmjEdPw/n5ijQdbLmbTER8KSL0ikpJyVowz9S21eIuiwAwgYgCQgHP37hl654tS0ntLsL7davD/WZLJUoBID5ZdhgrnALk9fWfVdNrWgDUIgIWq+qPLs/R8GBXSRCnHaxWL7qD4IAyoQJCAXx1HGwK0LgfTJpQBPDMMggjiD8Bv2wYo6sp45la9ohIGynM4POgBFA3hky6/YrB7wVLb7yI96kLXM1DPFwjkMl8"
}

/// Hands the last identify or attribute result to the next screen without copying images around.
enum ResultStore {
    static var identify: IdentifyResult?
    static var attribute: AttributeResult?
}
