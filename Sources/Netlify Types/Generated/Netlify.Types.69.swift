public import JSON
public import JSON_Macros

extension Netlify {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountUsageCapability: Hashable, Sendable, JSON.Coded {
        public var included: Int64?
        public var used: Int64?

        public init(included: Int64? = nil, used: Int64? = nil) {
            self.included = included
            self.used = used
        }
    }
}
