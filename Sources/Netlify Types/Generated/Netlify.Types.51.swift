public import JSON
public import JSON_Macros

extension Netlify {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HookType: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var events: [String]?
        public var fields: [JSON]?

        public init(name: String? = nil, events: [String]? = nil, fields: [JSON]? = nil) {
            self.name = name
            self.events = events
            self.fields = fields
        }
    }
}
