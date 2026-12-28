public import JSON
public import JSON_Macros

extension Netlify {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TrafficRulesConfig: Hashable, Sendable, JSON.Coded {
        public var action: Netlify.TrafficRulesConfig.Action?

        public init(action: Netlify.TrafficRulesConfig.Action? = nil) {
            self.action = action
        }
    }
}

extension Netlify.TrafficRulesConfig.Action {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Config: Hashable, Sendable, JSON.Coded {
        public var to: String?
        public var rateLimitConfig: Netlify.TrafficRulesRateLimitConfig?
        public var aggregate: Netlify.TrafficRulesAggregateConfig?

        public init(to: String? = nil, rateLimitConfig: Netlify.TrafficRulesRateLimitConfig? = nil, aggregate: Netlify.TrafficRulesAggregateConfig? = nil) {
            self.to = to
            self.rateLimitConfig = rateLimitConfig
            self.aggregate = aggregate
        }
    }
}

extension Netlify.TrafficRulesConfig {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Action: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var config: Netlify.TrafficRulesConfig.Action.Config?

        public init(type: String? = nil, config: Netlify.TrafficRulesConfig.Action.Config? = nil) {
            self.type = type
            self.config = config
        }
    }
}
