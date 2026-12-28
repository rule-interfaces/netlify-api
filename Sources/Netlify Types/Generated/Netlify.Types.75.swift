public import JSON
public import JSON_Macros

extension Netlify {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TrafficRulesRateLimitConfig: Hashable, Sendable, JSON.Coded {
        public var algorithm: String?
        public var windowSize: Int64?
        public var windowLimit: Int64?

        public init(algorithm: String? = nil, windowSize: Int64? = nil, windowLimit: Int64? = nil) {
            self.algorithm = algorithm
            self.windowSize = windowSize
            self.windowLimit = windowLimit
        }
    }
}
