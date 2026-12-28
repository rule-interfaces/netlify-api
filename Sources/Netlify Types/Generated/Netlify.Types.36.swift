public import JSON
public import JSON_Macros

extension Netlify {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DatabaseMigrationDetail: Hashable, Sendable, JSON.Coded {
        public var version: Int64?
        public var name: String?
        public var path: String?
        public var content: String?

        public init(version: Int64? = nil, name: String? = nil, path: String? = nil, content: String? = nil) {
            self.version = version
            self.name = name
            self.path = path
            self.content = content
        }
    }
}
