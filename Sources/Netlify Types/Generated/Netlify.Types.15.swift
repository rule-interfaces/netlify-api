public import JSON
public import JSON_Macros

extension Netlify {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FunctionConfig: Hashable, Sendable, JSON.Coded {
        public var displayName: String?
        public var generator: String?
        public var buildData: JSON?
        public var memory: Int64?
        public var routes: [Netlify.FunctionRoute]?
        public var excludedRoutes: [Netlify.ExcludedFunctionRoute]?
        public var priority: Int64?
        public var region: String?
        public var trafficRules: Netlify.TrafficRulesConfig?
        public var vcpu: Double?
        public var eventSubscriptions: [String]?

        public init(
            displayName: String? = nil,
            generator: String? = nil,
            buildData: JSON? = nil,
            memory: Int64? = nil,
            routes: [Netlify.FunctionRoute]? = nil,
            excludedRoutes: [Netlify.ExcludedFunctionRoute]? = nil,
            priority: Int64? = nil,
            region: String? = nil,
            trafficRules: Netlify.TrafficRulesConfig? = nil,
            vcpu: Double? = nil,
            eventSubscriptions: [String]? = nil
        ) {
            self.displayName = displayName
            self.generator = generator
            self.buildData = buildData
            self.memory = memory
            self.routes = routes
            self.excludedRoutes = excludedRoutes
            self.priority = priority
            self.region = region
            self.trafficRules = trafficRules
            self.vcpu = vcpu
            self.eventSubscriptions = eventSubscriptions
        }
    }
}
