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
    public struct DevServerHooks: DevServerHooks.Interface, Sendable {
        public protocol Interface {
            func list(siteId: String) async throws(Netlify.Failure) -> [Netlify.DevServerHook]
            func create(siteId: String, _ request: NetlifyContracts1.Sites.DevServerHooks.Request.Create) async throws(Netlify.Failure) -> Netlify.DevServerHook
            func get(siteId: String, id: String) async throws(Netlify.Failure) -> Netlify.DevServerHook
            func update(siteId: String, id: String, _ request: NetlifyContracts1.Sites.DevServerHooks.Request.Update) async throws(Netlify.Failure)
            func delete(siteId: String, id: String) async throws(Netlify.Failure)
        }
    }
}

extension NetlifyContracts1.Sites.DevServerHooks: HTTP.Interface {}

extension NetlifyContracts1.Sites.DevServerHooks.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/sites"
        \.siteId
        "dev_server_hooks"
    }
}

extension NetlifyContracts1.Sites.DevServerHooks.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/sites"
        \.siteId
        "dev_server_hooks"
        HTTP.Body.json(NetlifyContracts1.Sites.DevServerHooks.Request.Create.self)
    }
}

extension NetlifyContracts1.Sites.DevServerHooks.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/sites"
        \.siteId
        "dev_server_hooks"
        \.id
    }
}

extension NetlifyContracts1.Sites.DevServerHooks.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/sites"
        \.siteId
        "dev_server_hooks"
        \.id
        HTTP.Body.json(NetlifyContracts1.Sites.DevServerHooks.Request.Update.self)
    }
}

extension NetlifyContracts1.Sites.DevServerHooks.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/sites"
        \.siteId
        "dev_server_hooks"
        \.id
    }
}

extension NetlifyContracts1.Sites.DevServerHooks {
    public enum Request {}
}

extension NetlifyContracts1.Sites.DevServerHooks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var title: String?
        public var branch: String?
        public var type: NetlifyContracts1.Sites.DevServerHooks.Request.Create.TypeValue?

        public init(title: String? = nil, branch: String? = nil, type: NetlifyContracts1.Sites.DevServerHooks.Request.Create.TypeValue? = nil) {
            self.title = title
            self.branch = branch
            self.type = type
        }
    }
}

extension NetlifyContracts1.Sites.DevServerHooks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var title: String?
        public var branch: String?
        public var type: NetlifyContracts1.Sites.DevServerHooks.Request.Update.TypeValue?

        public init(title: String? = nil, branch: String? = nil, type: NetlifyContracts1.Sites.DevServerHooks.Request.Update.TypeValue? = nil) {
            self.title = title
            self.branch = branch
            self.type = type
        }
    }
}

extension NetlifyContracts1.Sites.DevServerHooks.Request.Create.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "new_dev_server": .newDevServer
            case "content_refresh": .contentRefresh
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .newDevServer: "new_dev_server"
        case .contentRefresh: "content_refresh"
        case .other(let value): value
        }
    }
}

extension NetlifyContracts1.Sites.DevServerHooks.Request.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case newDevServer
        case contentRefresh
        case other(String)
    }
}

extension NetlifyContracts1.Sites.DevServerHooks.Request.Update.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "new_dev_server": .newDevServer
            case "content_refresh": .contentRefresh
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .newDevServer: "new_dev_server"
        case .contentRefresh: "content_refresh"
        case .other(let value): value
        }
    }
}

extension NetlifyContracts1.Sites.DevServerHooks.Request.Update {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case newDevServer
        case contentRefresh
        case other(String)
    }
}
