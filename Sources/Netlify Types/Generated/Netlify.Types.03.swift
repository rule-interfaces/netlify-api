public import Coder
import Form_IETF_RFC_3339
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Netlify {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Form: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var siteId: String?
        public var name: String?
        public var paths: [String]?
        public var submissionCount: Int32?
        public var fields: [JSON]?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: String? = nil,
            siteId: String? = nil,
            name: String? = nil,
            paths: [String]? = nil,
            submissionCount: Int32? = nil,
            fields: [JSON]? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.siteId = siteId
            self.name = name
            self.paths = paths
            self.submissionCount = submissionCount
            self.fields = fields
            self.createdAt = createdAt
        }
    }
}
