public import JSON
public import JSON_Macros

extension Netlify {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FunctionSchedule: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var cron: String?

        public init(name: String? = nil, cron: String? = nil) {
            self.name = name
            self.cron = cron
        }
    }
}
