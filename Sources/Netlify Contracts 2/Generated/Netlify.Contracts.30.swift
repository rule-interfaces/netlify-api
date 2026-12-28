public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Netlify_Types

extension NetlifyContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AgentRunners: AgentRunners.Interface, Sendable {
        public protocol Interface {
            var uploadUrl: NetlifyContracts2.AgentRunners.UploadUrl { get }
            var diff: NetlifyContracts2.AgentRunners.Diff { get }
            var sessions: NetlifyContracts2.AgentRunners.Sessions { get }
            func list(_ query: NetlifyContracts2.AgentRunners.Request.ListQuery) async throws(Netlify.Failure) -> [Netlify.AgentRunner]
            func create(_ query: NetlifyContracts2.AgentRunners.Request.CreateQuery) async throws(Netlify.Failure) -> Netlify.AgentRunner
            func get(agentRunnerId: String) async throws(Netlify.Failure) -> Netlify.AgentRunner
            func update(agentRunnerId: String) async throws(Netlify.Failure) -> Netlify.AgentRunner
            func delete(agentRunnerId: String) async throws(Netlify.Failure)
            func stop(agentRunnerId: String) async throws(Netlify.Failure)
            func archive(agentRunnerId: String) async throws(Netlify.Failure)
            func pullRequest(agentRunnerId: String) async throws(Netlify.Failure) -> Netlify.AgentRunner
            func commit(agentRunnerId: String, _ query: NetlifyContracts2.AgentRunners.Request.CommitQuery) async throws(Netlify.Failure) -> Netlify.AgentRunner
        }
    }
}

extension NetlifyContracts2.AgentRunners: HTTP.Interface {}

extension NetlifyContracts2.AgentRunners.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/agent_runners"
        HTTP.Query.form(NetlifyContracts2.AgentRunners.Request.ListQuery.self)
    }
}

extension NetlifyContracts2.AgentRunners.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/agent_runners"
        HTTP.Query.form(NetlifyContracts2.AgentRunners.Request.CreateQuery.self)
    }
}

extension NetlifyContracts2.AgentRunners.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/agent_runners"
        \.agentRunnerId
    }
}

extension NetlifyContracts2.AgentRunners.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/agent_runners"
        \.agentRunnerId
    }
}

extension NetlifyContracts2.AgentRunners.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/agent_runners"
        \.agentRunnerId
    }
}

extension NetlifyContracts2.AgentRunners.Stop: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/agent_runners"
        \.agentRunnerId
        "stop"
    }
}

extension NetlifyContracts2.AgentRunners.Archive: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/agent_runners"
        \.agentRunnerId
        "archive"
    }
}

extension NetlifyContracts2.AgentRunners.PullRequest: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/agent_runners"
        \.agentRunnerId
        "pull_request"
    }
}

extension NetlifyContracts2.AgentRunners.Commit: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/agent_runners"
        \.agentRunnerId
        "commit"
        HTTP.Query.form(NetlifyContracts2.AgentRunners.Request.CommitQuery.self)
    }
}

extension NetlifyContracts2.AgentRunners {
    public enum Request {}
}

extension NetlifyContracts2.AgentRunners.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var siteId: String
        public var accountId: String
        public var page: Int32?
        public var perPage: Int32?
        public var state: String?
        public var title: String?
        public var branch: String?
        public var resultBranch: String?
        public var userId: String?
        public var from: Int64?
        public var to: Int64?

        public init(
            siteId: String,
            accountId: String,
            page: Int32? = nil,
            perPage: Int32? = nil,
            state: String? = nil,
            title: String? = nil,
            branch: String? = nil,
            resultBranch: String? = nil,
            userId: String? = nil,
            from: Int64? = nil,
            to: Int64? = nil
        ) {
            self.siteId = siteId
            self.accountId = accountId
            self.page = page
            self.perPage = perPage
            self.state = state
            self.title = title
            self.branch = branch
            self.resultBranch = resultBranch
            self.userId = userId
            self.from = from
            self.to = to
        }
    }
}

extension NetlifyContracts2.AgentRunners.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form::Form.Coded {
        public var siteId: String
        public var deployId: String?
        public var branch: String?
        public var prompt: String?
        public var agent: String?
        public var model: String?
        public var parentAgentRunnerId: String?
        public var devServerImage: String?
        public var fileKeys: Netlify.Joined<String>?

        public init(
            siteId: String,
            deployId: String? = nil,
            branch: String? = nil,
            prompt: String? = nil,
            agent: String? = nil,
            model: String? = nil,
            parentAgentRunnerId: String? = nil,
            devServerImage: String? = nil,
            fileKeys: Netlify.Joined<String>? = nil
        ) {
            self.siteId = siteId
            self.deployId = deployId
            self.branch = branch
            self.prompt = prompt
            self.agent = agent
            self.model = model
            self.parentAgentRunnerId = parentAgentRunnerId
            self.devServerImage = devServerImage
            self.fileKeys = fileKeys
        }
    }
}

extension NetlifyContracts2.AgentRunners.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct CommitQuery: Hashable, Sendable, Form::Form.Coded {
        public var targetBranch: String

        public init(targetBranch: String) {
            self.targetBranch = targetBranch
        }
    }
}
