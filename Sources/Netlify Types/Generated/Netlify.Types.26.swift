public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Netlify {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DevServer: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var siteId: String?
        public var branch: String?
        public var url: String?
        public var state: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var startingAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var errorAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var liveAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var doneAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var title: String?

        public init(
            id: String? = nil,
            siteId: String? = nil,
            branch: String? = nil,
            url: String? = nil,
            state: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            startingAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            errorAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            liveAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            doneAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            title: String? = nil
        ) {
            self.id = id
            self.siteId = siteId
            self.branch = branch
            self.url = url
            self.state = state
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.startingAt = startingAt
            self.errorAt = errorAt
            self.liveAt = liveAt
            self.doneAt = doneAt
            self.title = title
        }
    }
}
