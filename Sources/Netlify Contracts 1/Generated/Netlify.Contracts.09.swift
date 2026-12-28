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
    public struct Snippets: Snippets.Interface, Sendable {
        public protocol Interface {
            func list(siteId: String) async throws(Netlify.Failure) -> [Netlify.Snippet]
            func create(siteId: String, _ request: NetlifyContracts1.Sites.Snippets.Request.Create) async throws(Netlify.Failure) -> Netlify.Snippet
            func get(siteId: String, snippetId: String) async throws(Netlify.Failure) -> Netlify.Snippet
            func update(siteId: String, snippetId: String, _ request: NetlifyContracts1.Sites.Snippets.Request.Update) async throws(Netlify.Failure)
            func delete(siteId: String, snippetId: String) async throws(Netlify.Failure)
        }
    }
}

extension NetlifyContracts1.Sites.Snippets: HTTP.Interface {}

extension NetlifyContracts1.Sites.Snippets.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/sites"
        \.siteId
        "snippets"
    }
}

extension NetlifyContracts1.Sites.Snippets.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/sites"
        \.siteId
        "snippets"
        HTTP.Body.json(NetlifyContracts1.Sites.Snippets.Request.Create.self)
    }
}

extension NetlifyContracts1.Sites.Snippets.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/sites"
        \.siteId
        "snippets"
        \.snippetId
    }
}

extension NetlifyContracts1.Sites.Snippets.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/sites"
        \.siteId
        "snippets"
        \.snippetId
        HTTP.Body.json(NetlifyContracts1.Sites.Snippets.Request.Update.self)
    }
}

extension NetlifyContracts1.Sites.Snippets.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/sites"
        \.siteId
        "snippets"
        \.snippetId
    }
}

extension NetlifyContracts1.Sites.Snippets {
    public enum Request {}
}

extension NetlifyContracts1.Sites.Snippets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var id: Int32?
        public var siteId: String?
        public var title: String?
        public var general: String?
        public var generalPosition: String?
        public var goal: String?
        public var goalPosition: String?

        public init(id: Int32? = nil, siteId: String? = nil, title: String? = nil, general: String? = nil, generalPosition: String? = nil, goal: String? = nil, goalPosition: String? = nil) {
            self.id = id
            self.siteId = siteId
            self.title = title
            self.general = general
            self.generalPosition = generalPosition
            self.goal = goal
            self.goalPosition = goalPosition
        }
    }
}

extension NetlifyContracts1.Sites.Snippets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var id: Int32?
        public var siteId: String?
        public var title: String?
        public var general: String?
        public var generalPosition: String?
        public var goal: String?
        public var goalPosition: String?

        public init(id: Int32? = nil, siteId: String? = nil, title: String? = nil, general: String? = nil, generalPosition: String? = nil, goal: String? = nil, goalPosition: String? = nil) {
            self.id = id
            self.siteId = siteId
            self.title = title
            self.general = general
            self.generalPosition = generalPosition
            self.goal = goal
            self.goalPosition = goalPosition
        }
    }
}
