public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Netlify {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnvVar: Hashable, Sendable, JSON.Coded {
        public var key: String?
        public var scopes: [Netlify.EnvVar.Scopes]?
        public var values: [Netlify.EnvVarValue]?
        public var isSecret: Bool?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedBy: Netlify.EnvVarUser?

        public init(
            key: String? = nil,
            scopes: [Netlify.EnvVar.Scopes]? = nil,
            values: [Netlify.EnvVarValue]? = nil,
            isSecret: Bool? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedBy: Netlify.EnvVarUser? = nil
        ) {
            self.key = key
            self.scopes = scopes
            self.values = values
            self.isSecret = isSecret
            self.updatedAt = updatedAt
            self.updatedBy = updatedBy
        }
    }
}

extension Netlify.EnvVar.Scopes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "builds": .builds
            case "functions": .functions
            case "runtime": .runtime
            case "post-processing": .postProcessing
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .builds: "builds"
        case .functions: "functions"
        case .runtime: "runtime"
        case .postProcessing: "post-processing"
        case .other(let value): value
        }
    }
}

extension Netlify.EnvVar {
    public enum Scopes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case builds
        case functions
        case runtime
        case postProcessing
        case other(String)
    }
}
