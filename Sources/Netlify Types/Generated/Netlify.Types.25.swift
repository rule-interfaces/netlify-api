public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Netlify {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SplitTest: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var siteId: String?
        public var name: String?
        public var path: String?
        public var branches: [JSON]?
        public var active: Bool?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var unpublishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: String? = nil,
            siteId: String? = nil,
            name: String? = nil,
            path: String? = nil,
            branches: [JSON]? = nil,
            active: Bool? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            unpublishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.siteId = siteId
            self.name = name
            self.path = path
            self.branches = branches
            self.active = active
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.unpublishedAt = unpublishedAt
        }
    }
}
