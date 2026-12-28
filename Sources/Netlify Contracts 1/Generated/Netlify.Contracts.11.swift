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
    public struct BuildHooks: BuildHooks.Interface, Sendable {
        public protocol Interface {
            func list(siteId: String) async throws(Netlify.Failure) -> [Netlify.BuildHook]
            func create(siteId: String, _ request: NetlifyContracts1.Sites.BuildHooks.Request.Create) async throws(Netlify.Failure) -> Netlify.BuildHook
            func get(siteId: String, id: String) async throws(Netlify.Failure) -> Netlify.BuildHook
            func update(siteId: String, id: String, _ request: NetlifyContracts1.Sites.BuildHooks.Request.Update) async throws(Netlify.Failure)
            func delete(siteId: String, id: String) async throws(Netlify.Failure)
        }
    }
}

extension NetlifyContracts1.Sites.BuildHooks: HTTP.Interface {}

extension NetlifyContracts1.Sites.BuildHooks.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/sites"
        \.siteId
        "build_hooks"
    }
}

extension NetlifyContracts1.Sites.BuildHooks.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/sites"
        \.siteId
        "build_hooks"
        HTTP.Body.json(NetlifyContracts1.Sites.BuildHooks.Request.Create.self)
    }
}

extension NetlifyContracts1.Sites.BuildHooks.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/sites"
        \.siteId
        "build_hooks"
        \.id
    }
}

extension NetlifyContracts1.Sites.BuildHooks.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/sites"
        \.siteId
        "build_hooks"
        \.id
        HTTP.Body.json(NetlifyContracts1.Sites.BuildHooks.Request.Update.self)
    }
}

extension NetlifyContracts1.Sites.BuildHooks.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/sites"
        \.siteId
        "build_hooks"
        \.id
    }
}

extension NetlifyContracts1.Sites.BuildHooks {
    public enum Request {}
}

extension NetlifyContracts1.Sites.BuildHooks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var title: String?
        public var branch: String?

        public init(title: String? = nil, branch: String? = nil) {
            self.title = title
            self.branch = branch
        }
    }
}

extension NetlifyContracts1.Sites.BuildHooks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var title: String?
        public var branch: String?

        public init(title: String? = nil, branch: String? = nil) {
            self.title = title
            self.branch = branch
        }
    }
}
