public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Netlify_Types

extension NetlifyContracts1.Sites {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AgentRunnerHooks: AgentRunnerHooks.Interface, Sendable {
        public protocol Interface {
            func list(siteId: String) async throws(Netlify.Failure) -> [Netlify.AgentRunnerHook]
            func create(siteId: String, _ request: NetlifyContracts1.Sites.AgentRunnerHooks.Request.Create) async throws(Netlify.Failure) -> Netlify.AgentRunnerHookCreated
            func get(siteId: String, id: String) async throws(Netlify.Failure) -> Netlify.AgentRunnerHook
            func update(siteId: String, id: String, _ request: NetlifyContracts1.Sites.AgentRunnerHooks.Request.Update) async throws(Netlify.Failure)
            func delete(siteId: String, id: String) async throws(Netlify.Failure)
        }
    }
}

extension NetlifyContracts1.Sites.AgentRunnerHooks: HTTP.Interface {}

extension NetlifyContracts1.Sites.AgentRunnerHooks.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/sites"
        \.siteId
        "agent_runner_hooks"
    }
}

extension NetlifyContracts1.Sites.AgentRunnerHooks.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/sites"
        \.siteId
        "agent_runner_hooks"
        HTTP.Body.json(NetlifyContracts1.Sites.AgentRunnerHooks.Request.Create.self)
    }
}

extension NetlifyContracts1.Sites.AgentRunnerHooks.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/sites"
        \.siteId
        "agent_runner_hooks"
        \.id
    }
}

extension NetlifyContracts1.Sites.AgentRunnerHooks.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/sites"
        \.siteId
        "agent_runner_hooks"
        \.id
        HTTP.Body.json(NetlifyContracts1.Sites.AgentRunnerHooks.Request.Update.self)
    }
}

extension NetlifyContracts1.Sites.AgentRunnerHooks.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/sites"
        \.siteId
        "agent_runner_hooks"
        \.id
    }
}

extension NetlifyContracts1.Sites.AgentRunnerHooks {
    public enum Request {}
}

extension NetlifyContracts1.Sites.AgentRunnerHooks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var title: String?
        public var branch: String?
        public var prompt: String?
        public var agent: String?

        public init(title: String? = nil, branch: String? = nil, prompt: String? = nil, agent: String? = nil) {
            self.title = title
            self.branch = branch
            self.prompt = prompt
            self.agent = agent
        }
    }
}

extension NetlifyContracts1.Sites.AgentRunnerHooks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var title: String?
        public var branch: String?
        public var prompt: String?
        public var agent: String?

        public init(title: String? = nil, branch: String? = nil, prompt: String? = nil, agent: String? = nil) {
            self.title = title
            self.branch = branch
            self.prompt = prompt
            self.agent = agent
        }
    }
}
