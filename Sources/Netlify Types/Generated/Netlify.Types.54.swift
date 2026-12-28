public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Netlify {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessToken: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var accessToken: String?
        public var userId: String?
        public var userEmail: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(id: String? = nil, accessToken: String? = nil, userId: String? = nil, userEmail: String? = nil, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.id = id
            self.accessToken = accessToken
            self.userId = userId
            self.userEmail = userEmail
            self.createdAt = createdAt
        }
    }
}
