public import JSON
public import JSON_Macros

extension Netlify {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentRunnerUser: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var fullName: String?
        public var email: String?
        public var avatarUrl: String?

        public init(id: String? = nil, fullName: String? = nil, email: String? = nil, avatarUrl: String? = nil) {
            self.id = id
            self.fullName = fullName
            self.email = email
            self.avatarUrl = avatarUrl
        }
    }
}
