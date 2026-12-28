public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Netlify {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BuildHook: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var title: String?
        public var branch: String?
        public var url: String?
        public var siteId: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(id: String? = nil, title: String? = nil, branch: String? = nil, url: String? = nil, siteId: String? = nil, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.id = id
            self.title = title
            self.branch = branch
            self.url = url
            self.siteId = siteId
            self.createdAt = createdAt
        }
    }
}
