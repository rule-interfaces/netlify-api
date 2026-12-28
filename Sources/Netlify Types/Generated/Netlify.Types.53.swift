public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Netlify {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Ticket: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var clientId: String?
        public var authorized: Bool?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(id: String? = nil, clientId: String? = nil, authorized: Bool? = nil, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.id = id
            self.clientId = clientId
            self.authorized = authorized
            self.createdAt = createdAt
        }
    }
}
