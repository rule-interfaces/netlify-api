public import JSON
public import JSON_Macros

extension Netlify {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TrafficRulesAggregateConfig: Hashable, Sendable, JSON.Coded {
        public var keys: [Netlify.TrafficRulesAggregateConfig.Keys]?

        public init(keys: [Netlify.TrafficRulesAggregateConfig.Keys]? = nil) {
            self.keys = keys
        }
    }
}

extension Netlify.TrafficRulesAggregateConfig.Keys.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ip": .ip
            case "domain": .domain
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ip: "ip"
        case .domain: "domain"
        case .other(let value): value
        }
    }
}

extension Netlify.TrafficRulesAggregateConfig.Keys {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ip
        case domain
        case other(String)
    }
}

extension Netlify.TrafficRulesAggregateConfig {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Keys: Hashable, Sendable, JSON.Coded {
        public var type: Netlify.TrafficRulesAggregateConfig.Keys.TypeValue?

        public init(type: Netlify.TrafficRulesAggregateConfig.Keys.TypeValue? = nil) {
            self.type = type
        }
    }
}
