public import JSON
public import JSON_Macros

extension Netlify {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PluginRun: Hashable, Sendable, JSON.Coded {
        public var package: String?
        public var version: String?
        public var state: String?
        public var reportingEvent: String?
        public var title: String?
        public var summary: String?
        public var text: String?
        public var deployId: String?

        public init(
            package: String? = nil,
            version: String? = nil,
            state: String? = nil,
            reportingEvent: String? = nil,
            title: String? = nil,
            summary: String? = nil,
            text: String? = nil,
            deployId: String? = nil
        ) {
            self.package = package
            self.version = version
            self.state = state
            self.reportingEvent = reportingEvent
            self.title = title
            self.summary = summary
            self.text = text
            self.deployId = deployId
        }
    }
}
