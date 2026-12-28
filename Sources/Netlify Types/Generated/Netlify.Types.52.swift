public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Netlify {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Hook: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var siteId: String?
        public var type: String?
        public var event: String?
        public var data: JSON?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var disabled: Bool?

        public init(
            id: String? = nil,
            siteId: String? = nil,
            type: String? = nil,
            event: String? = nil,
            data: JSON? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            disabled: Bool? = nil
        ) {
            self.id = id
            self.siteId = siteId
            self.type = type
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.disabled = disabled
        }
    }
}
