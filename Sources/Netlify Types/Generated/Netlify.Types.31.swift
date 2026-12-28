public import JSON
public import JSON_Macros

extension Netlify {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DatabaseComputeSettings: Hashable, Sendable, JSON.Coded {
        public var minCu: Double?
        public var maxCu: Double?
        public var sleepTimeoutSeconds: Int64?

        public init(minCu: Double? = nil, maxCu: Double? = nil, sleepTimeoutSeconds: Int64? = nil) {
            self.minCu = minCu
            self.maxCu = maxCu
            self.sleepTimeoutSeconds = sleepTimeoutSeconds
        }
    }
}
