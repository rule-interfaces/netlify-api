import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Netlify_Types

extension NetlifyContracts2.AgentRunners {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sessions: Sessions.Interface, Sendable {
        public protocol Interface {
            func list(agentRunnerId: String, _ query: NetlifyContracts2.AgentRunners.Sessions.Request.ListQuery) async throws(Netlify.Failure) -> [Netlify.AgentRunnerSession]
            func create(
                agentRunnerId: String,
                _ query: NetlifyContracts2.AgentRunners.Sessions.Request.CreateQuery,
                _ request: NetlifyContracts2.AgentRunners.Sessions.Request.Create
            ) async throws(Netlify.Failure) -> Netlify.AgentRunnerSession
            func get(agentRunnerId: String, agentRunnerSessionId: String) async throws(Netlify.Failure) -> Netlify.AgentRunnerSession
            func update(
                agentRunnerId: String,
                agentRunnerSessionId: String,
                _ query: NetlifyContracts2.AgentRunners.Sessions.Request.UpdateQuery
            ) async throws(Netlify.Failure) -> Netlify.AgentRunnerSession
            func delete(agentRunnerId: String, agentRunnerSessionId: String) async throws(Netlify.Failure)
            func stop(agentRunnerId: String, agentRunnerSessionId: String) async throws(Netlify.Failure)
            func answer(
                agentRunnerId: String,
                agentRunnerSessionId: String,
                _ request: NetlifyContracts2.AgentRunners.Sessions.Request.Answer
            ) async throws(Netlify.Failure) -> Netlify.AgentRunnerSession
        }
    }
}

extension NetlifyContracts2.AgentRunners.Sessions: HTTP.Interface {}

extension NetlifyContracts2.AgentRunners.Sessions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/agent_runners"
        \.agentRunnerId
        "sessions"
        HTTP.Query.form(NetlifyContracts2.AgentRunners.Sessions.Request.ListQuery.self)
    }
}

extension NetlifyContracts2.AgentRunners.Sessions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/agent_runners"
        \.agentRunnerId
        "sessions"
        HTTP.Query.form(NetlifyContracts2.AgentRunners.Sessions.Request.CreateQuery.self)
        HTTP.Body.json(NetlifyContracts2.AgentRunners.Sessions.Request.Create.self)
    }
}

extension NetlifyContracts2.AgentRunners.Sessions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/agent_runners"
        \.agentRunnerId
        "sessions"
        \.agentRunnerSessionId
    }
}

extension NetlifyContracts2.AgentRunners.Sessions.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/agent_runners"
        \.agentRunnerId
        "sessions"
        \.agentRunnerSessionId
        HTTP.Query.form(NetlifyContracts2.AgentRunners.Sessions.Request.UpdateQuery.self)
    }
}

extension NetlifyContracts2.AgentRunners.Sessions.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/agent_runners"
        \.agentRunnerId
        "sessions"
        \.agentRunnerSessionId
    }
}

extension NetlifyContracts2.AgentRunners.Sessions.Stop: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/agent_runners"
        \.agentRunnerId
        "sessions"
        \.agentRunnerSessionId
        "stop"
    }
}

extension NetlifyContracts2.AgentRunners.Sessions.Answer: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/agent_runners"
        \.agentRunnerId
        "sessions"
        \.agentRunnerSessionId
        "answers"
        HTTP.Body.json(NetlifyContracts2.AgentRunners.Sessions.Request.Answer.self)
    }
}

extension NetlifyContracts2.AgentRunners.Sessions {
    public enum Request {}
}

extension NetlifyContracts2.AgentRunners.Sessions.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var page: Int32?
        public var perPage: Int32?
        public var state: String?
        public var from: Int64?
        public var to: Int64?
        public var orderBy: NetlifyContracts2.AgentRunners.Sessions.Request.ListQuery.OrderBy?

        public init(
            page: Int32? = nil,
            perPage: Int32? = nil,
            state: String? = nil,
            from: Int64? = nil,
            to: Int64? = nil,
            orderBy: NetlifyContracts2.AgentRunners.Sessions.Request.ListQuery.OrderBy? = nil
        ) {
            self.page = page
            self.perPage = perPage
            self.state = state
            self.from = from
            self.to = to
            self.orderBy = orderBy
        }
    }
}

extension NetlifyContracts2.AgentRunners.Sessions.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form::Form.Coded {
        public var prompt: String?
        public var agent: String?
        public var model: String?
        public var fileKeys: Netlify.Joined<String>?

        public init(prompt: String? = nil, agent: String? = nil, model: String? = nil, fileKeys: Netlify.Joined<String>? = nil) {
            self.prompt = prompt
            self.agent = agent
            self.model = model
            self.fileKeys = fileKeys
        }
    }
}

extension NetlifyContracts2.AgentRunners.Sessions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var prompt: String?
        public var agent: String?
        public var model: String?
        public var mode: NetlifyContracts2.AgentRunners.Sessions.Request.Create.Mode?

        public init(prompt: String? = nil, agent: String? = nil, model: String? = nil, mode: NetlifyContracts2.AgentRunners.Sessions.Request.Create.Mode? = nil) {
            self.prompt = prompt
            self.agent = agent
            self.model = model
            self.mode = mode
        }
    }
}

extension NetlifyContracts2.AgentRunners.Sessions.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form::Form.Coded {
        public var isPublished: Bool?

        public init(isPublished: Bool? = nil) {
            self.isPublished = isPublished
        }
    }
}

extension NetlifyContracts2.AgentRunners.Sessions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Answer: Hashable, Sendable, JSON.Coded {
        @Named("refId")
        public var refId: String
        public var response: [JSON]?
        public var skipped: Bool?
        public var instruction: String?

        public init(refId: String, response: [JSON]? = nil, skipped: Bool? = nil, instruction: String? = nil) {
            self.refId = refId
            self.response = response
            self.skipped = skipped
            self.instruction = instruction
        }
    }
}

extension NetlifyContracts2.AgentRunners.Sessions.Request.ListQuery.OrderBy {
    public var description: String { rawValue }
}

extension NetlifyContracts2.AgentRunners.Sessions.Request.ListQuery {
    public enum OrderBy: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension NetlifyContracts2.AgentRunners.Sessions.Request.Create.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "normal": .normal
            case "ask": .ask
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .normal: "normal"
        case .ask: "ask"
        case .other(let value): value
        }
    }
}

extension NetlifyContracts2.AgentRunners.Sessions.Request.Create {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case normal
        case ask
        case other(String)
    }
}
