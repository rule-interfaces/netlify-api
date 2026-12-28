public import JSON
public import JSON_Macros

extension Netlify {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentRunnerSessionConfig: Hashable, Sendable, JSON.Coded {
        public var agent: String?
        public var model: String?

        public init(agent: String? = nil, model: String? = nil) {
            self.agent = agent
            self.model = model
        }
    }
}
