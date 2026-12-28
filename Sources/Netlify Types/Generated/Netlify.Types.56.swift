public import JSON
public import JSON_Macros

extension Netlify {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Member: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var fullName: String?
        public var email: String?
        public var avatar: String?
        public var role: String?

        public init(id: String? = nil, fullName: String? = nil, email: String? = nil, avatar: String? = nil, role: String? = nil) {
            self.id = id
            self.fullName = fullName
            self.email = email
            self.avatar = avatar
            self.role = role
        }
    }
}
