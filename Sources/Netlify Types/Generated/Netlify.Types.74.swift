public import JSON
public import JSON_Macros

extension Netlify {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentRunnerSessionStep: Hashable, Sendable, JSON.Coded {
        public var title: String?
        public var message: String?

        public init(title: String? = nil, message: String? = nil) {
            self.title = title
            self.message = message
        }
    }
}
