public import JSON
public import JSON_Macros

extension Netlify {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DatabaseBranchResponse: Hashable, Sendable, JSON.Coded {
        public var connectionString: String?
        public var metadata: JSON?

        public init(connectionString: String? = nil, metadata: JSON? = nil) {
            self.connectionString = connectionString
            self.metadata = metadata
        }
    }
}
