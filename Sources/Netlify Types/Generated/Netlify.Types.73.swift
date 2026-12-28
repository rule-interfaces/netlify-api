public import JSON
public import JSON_Macros

extension Netlify {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentRunnerSessionInteraction: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var status: String?
        public var payload: JSON?
        public var response: [JSON]?

        public init(type: String? = nil, status: String? = nil, payload: JSON? = nil, response: [JSON]? = nil) {
            self.type = type
            self.status = status
            self.payload = payload
            self.response = response
        }
    }
}
