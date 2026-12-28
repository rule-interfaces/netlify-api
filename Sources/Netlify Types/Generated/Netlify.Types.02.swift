public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Netlify {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SiteFunction: Hashable, Sendable, JSON.Coded {
        public var branch: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var functions: [JSON]?
        public var id: String?
        public var logType: String?
        public var provider: String?

        public init(
            branch: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            functions: [JSON]? = nil,
            id: String? = nil,
            logType: String? = nil,
            provider: String? = nil
        ) {
            self.branch = branch
            self.createdAt = createdAt
            self.functions = functions
            self.id = id
            self.logType = logType
            self.provider = provider
        }
    }
}
