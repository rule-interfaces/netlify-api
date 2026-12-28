public import JSON
public import JSON_Macros

extension Netlify {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Function: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        public var sha: String?
        public var region: String?

        public init(id: String? = nil, name: String? = nil, sha: String? = nil, region: String? = nil) {
            self.id = id
            self.name = name
            self.sha = sha
            self.region = region
        }
    }
}
