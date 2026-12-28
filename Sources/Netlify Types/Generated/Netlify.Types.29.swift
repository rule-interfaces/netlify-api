public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Netlify {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentRunnerHookCreated: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var siteId: String?
        public var title: String?
        public var branch: String?
        public var prompt: String?
        public var agent: String?
        public var url: String?
        public var msg: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var secret: String?

        public init(
            id: String? = nil,
            siteId: String? = nil,
            title: String? = nil,
            branch: String? = nil,
            prompt: String? = nil,
            agent: String? = nil,
            url: String? = nil,
            msg: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            secret: String? = nil
        ) {
            self.id = id
            self.siteId = siteId
            self.title = title
            self.branch = branch
            self.prompt = prompt
            self.agent = agent
            self.url = url
            self.msg = msg
            self.createdAt = createdAt
            self.secret = secret
        }
    }
}
