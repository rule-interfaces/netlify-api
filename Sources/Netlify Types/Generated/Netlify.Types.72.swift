public import JSON
public import JSON_Macros

extension Netlify {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentRunnerSessionUsage: Hashable, Sendable, JSON.Coded {
        public var totalInputTokens: Int64?
        public var totalOutputTokens: Int64?
        public var totalCachedInputTokens: Int64?
        public var totalCachedOutputTokens: Int64?
        public var totalTokens: Int64?
        public var totalCreditsCost: Double?

        public init(
            totalInputTokens: Int64? = nil,
            totalOutputTokens: Int64? = nil,
            totalCachedInputTokens: Int64? = nil,
            totalCachedOutputTokens: Int64? = nil,
            totalTokens: Int64? = nil,
            totalCreditsCost: Double? = nil
        ) {
            self.totalInputTokens = totalInputTokens
            self.totalOutputTokens = totalOutputTokens
            self.totalCachedInputTokens = totalCachedInputTokens
            self.totalCachedOutputTokens = totalCachedOutputTokens
            self.totalTokens = totalTokens
            self.totalCreditsCost = totalCreditsCost
        }
    }
}
