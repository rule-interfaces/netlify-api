public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Netlify {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Build: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var deployId: String?
        public var sha: String?
        public var done: Bool?
        public var error: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(id: String? = nil, deployId: String? = nil, sha: String? = nil, done: Bool? = nil, error: String? = nil, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.id = id
            self.deployId = deployId
            self.sha = sha
            self.done = done
            self.error = error
            self.createdAt = createdAt
        }
    }
}
