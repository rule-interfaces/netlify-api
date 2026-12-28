public import JSON
public import JSON_Macros

extension Netlify {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DatabaseResponse: Hashable, Sendable, JSON.Coded {
        public var connectionString: String?

        public init(connectionString: String? = nil) {
            self.connectionString = connectionString
        }
    }
}
