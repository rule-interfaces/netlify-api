public import JSON
public import JSON_Macros

extension Netlify {
    @Coded(keys: .snake, nulls: .omitted)
    public struct File: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var path: String?
        public var sha: String?
        public var mimeType: String?
        public var size: Int64?

        public init(id: String? = nil, path: String? = nil, sha: String? = nil, mimeType: String? = nil, size: Int64? = nil) {
            self.id = id
            self.path = path
            self.sha = sha
            self.mimeType = mimeType
            self.size = size
        }
    }
}
