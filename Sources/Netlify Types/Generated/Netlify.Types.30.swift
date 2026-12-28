public import JSON
public import JSON_Macros

extension Netlify {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayToken: Hashable, Sendable, JSON.Coded {
        public var token: String?
        public var url: String?
        public var expiresAt: Int64?

        public init(token: String? = nil, url: String? = nil, expiresAt: Int64? = nil) {
            self.token = token
            self.url = url
            self.expiresAt = expiresAt
        }
    }
}
