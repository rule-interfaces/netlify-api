public import JSON
public import JSON_Macros

extension Netlify {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Snippet: Hashable, Sendable, JSON.Coded {
        public var id: Int32?
        public var siteId: String?
        public var title: String?
        public var general: String?
        public var generalPosition: String?
        public var goal: String?
        public var goalPosition: String?

        public init(id: Int32? = nil, siteId: String? = nil, title: String? = nil, general: String? = nil, generalPosition: String? = nil, goal: String? = nil, goalPosition: String? = nil) {
            self.id = id
            self.siteId = siteId
            self.title = title
            self.general = general
            self.generalPosition = generalPosition
            self.goal = goal
            self.goalPosition = goalPosition
        }
    }
}
