public import JSON
public import JSON_Macros

extension Netlify {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeployEnvironmentVariable: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var value: String
        public var isSecret: Bool
        public var scopes: [Netlify.DeployEnvironmentVariable.Scopes]

        public init(key: String, value: String, isSecret: Bool, scopes: [Netlify.DeployEnvironmentVariable.Scopes]) {
            self.key = key
            self.value = value
            self.isSecret = isSecret
            self.scopes = scopes
        }
    }
}

extension Netlify.DeployEnvironmentVariable.Scopes {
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

extension Netlify.DeployEnvironmentVariable {
    public enum Scopes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case builds
        case functions
        case runtime
        case postProcessing
        case other(String)
    }
}
