public import JSON
public import JSON_Macros

extension Netlify {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResetDatabaseBranchResponse: Hashable, Sendable, JSON.Coded {
        public var reset: Bool?
        public var connectionString: String?
        public var metadata: JSON?

        public init(reset: Bool? = nil, connectionString: String? = nil, metadata: JSON? = nil) {
            self.reset = reset
            self.connectionString = connectionString
            self.metadata = metadata
        }
    }
}
