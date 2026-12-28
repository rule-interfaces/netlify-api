public import JSON
public import JSON_Macros

extension Netlify {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProviderDefinition: Hashable, Sendable, JSON.Coded {
        public var tokenEnvVar: String?
        public var urlEnvVar: String?
        public var models: [String]?

        public init(tokenEnvVar: String? = nil, urlEnvVar: String? = nil, models: [String]? = nil) {
            self.tokenEnvVar = tokenEnvVar
            self.urlEnvVar = urlEnvVar
            self.models = models
        }
    }
}
