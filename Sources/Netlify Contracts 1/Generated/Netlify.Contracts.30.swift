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

extension NetlifyContracts1.Sites {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DevServers: DevServers.Interface, Sendable {
        public protocol Interface {
            func list(siteId: String, _ query: NetlifyContracts1.Sites.DevServers.Request.ListQuery) async throws(Netlify.Failure) -> [Netlify.DevServer]
            func create(siteId: String, _ query: NetlifyContracts1.Sites.DevServers.Request.CreateQuery) async throws(Netlify.Failure) -> [Netlify.DevServer]
            func delete(siteId: String, _ query: NetlifyContracts1.Sites.DevServers.Request.DeleteQuery) async throws(Netlify.Failure)
            func get(siteId: String, devServerId: String) async throws(Netlify.Failure) -> Netlify.DevServer
            func activity(siteId: String, devServerId: String) async throws(Netlify.Failure) -> Netlify.DevServer
            func state(siteId: String, devServerId: String, _ request: NetlifyContracts1.Sites.DevServers.Request.State) async throws(Netlify.Failure) -> Netlify.DevServer
        }
    }
}

extension NetlifyContracts1.Sites.DevServers: HTTP.Interface {}

extension NetlifyContracts1.Sites.DevServers.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/sites"
        \.siteId
        "dev_servers"
        HTTP.Query.form(NetlifyContracts1.Sites.DevServers.Request.ListQuery.self)
    }
}

extension NetlifyContracts1.Sites.DevServers.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/sites"
        \.siteId
        "dev_servers"
        HTTP.Query.form(NetlifyContracts1.Sites.DevServers.Request.CreateQuery.self)
    }
}

extension NetlifyContracts1.Sites.DevServers.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/sites"
        \.siteId
        "dev_servers"
        HTTP.Query.form(NetlifyContracts1.Sites.DevServers.Request.DeleteQuery.self)
    }
}

extension NetlifyContracts1.Sites.DevServers.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/sites"
        \.siteId
        "dev_servers"
        \.devServerId
    }
}

extension NetlifyContracts1.Sites.DevServers.Activity: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/sites"
        \.siteId
        "dev_servers"
        \.devServerId
        "activity"
    }
}

extension NetlifyContracts1.Sites.DevServers.State: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/sites"
        \.siteId
        "dev_servers"
        \.devServerId
        "state"
        HTTP.Body.json(NetlifyContracts1.Sites.DevServers.Request.State.self)
    }
}

extension NetlifyContracts1.Sites.DevServers {
    public enum Request {}
}

extension NetlifyContracts1.Sites.DevServers.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var page: Int32?
        public var perPage: Int32?

        public init(page: Int32? = nil, perPage: Int32? = nil) {
            self.page = page
            self.perPage = perPage
        }
    }
}

extension NetlifyContracts1.Sites.DevServers.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form::Form.Coded {
        public var branch: String?

        public init(branch: String? = nil) {
            self.branch = branch
        }
    }
}

extension NetlifyContracts1.Sites.DevServers.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form::Form.Coded {
        public var branch: String?

        public init(branch: String? = nil) {
            self.branch = branch
        }
    }
}

extension NetlifyContracts1.Sites.DevServers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct State: Hashable, Sendable, JSON.Coded {
        public var state: NetlifyContracts1.Sites.DevServers.Request.State.StateValue
        public var taskId: String?
        public var error: String?

        public init(state: NetlifyContracts1.Sites.DevServers.Request.State.StateValue, taskId: String? = nil, error: String? = nil) {
            self.state = state
            self.taskId = taskId
            self.error = error
        }
    }
}

extension NetlifyContracts1.Sites.DevServers.Request.State.StateValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "starting": .starting
            case "live": .live
            case "error": .error
            case "done": .done
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .starting: "starting"
        case .live: "live"
        case .error: "error"
        case .done: "done"
        case .other(let value): value
        }
    }
}

extension NetlifyContracts1.Sites.DevServers.Request.State {
    public enum StateValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case starting
        case live
        case error
        case done
        case other(String)
    }
}
