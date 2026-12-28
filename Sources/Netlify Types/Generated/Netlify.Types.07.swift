public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Netlify {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Asset: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var siteId: String?
        public var creatorId: String?
        public var name: String?
        public var state: String?
        public var contentType: String?
        public var url: String?
        public var key: String?
        public var visibility: String?
        public var size: Int64?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: String? = nil,
            siteId: String? = nil,
            creatorId: String? = nil,
            name: String? = nil,
            state: String? = nil,
            contentType: String? = nil,
            url: String? = nil,
            key: String? = nil,
            visibility: String? = nil,
            size: Int64? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.siteId = siteId
            self.creatorId = creatorId
            self.name = name
            self.state = state
            self.contentType = contentType
            self.url = url
            self.key = key
            self.visibility = visibility
            self.size = size
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}
