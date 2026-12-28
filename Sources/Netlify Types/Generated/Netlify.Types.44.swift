public import JSON
public import JSON_Macros

extension Netlify {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnvVarValue: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var value: String?
        public var context: Netlify.EnvVarValue.Context?
        public var contextParameter: String?

        public init(id: String? = nil, value: String? = nil, context: Netlify.EnvVarValue.Context? = nil, contextParameter: String? = nil) {
            self.id = id
            self.value = value
            self.context = context
            self.contextParameter = contextParameter
        }
    }
}

extension Netlify.EnvVarValue.Context {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "all": .all
            case "dev": .dev
            case "dev-server": .devServer
            case "branch-deploy": .branchDeploy
            case "deploy-preview": .deployPreview
            case "production": .production
            case "branch": .branch
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .all: "all"
        case .dev: "dev"
        case .devServer: "dev-server"
        case .branchDeploy: "branch-deploy"
        case .deployPreview: "deploy-preview"
        case .production: "production"
        case .branch: "branch"
        case .other(let value): value
        }
    }
}

extension Netlify.EnvVarValue {
    public enum Context: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case dev
        case devServer
        case branchDeploy
        case deployPreview
        case production
        case branch
        case other(String)
    }
}
