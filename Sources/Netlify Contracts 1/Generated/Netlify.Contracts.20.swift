public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Netlify_Types

extension NetlifyContracts1.Sites {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Plugins: Plugins.Interface, Sendable {
        public protocol Interface {
            func update(siteId: String, package: String, _ request: NetlifyContracts1.Sites.Plugins.Request.Update) async throws(Netlify.Failure) -> Netlify.Plugin
        }
    }
}

extension NetlifyContracts1.Sites.Plugins: HTTP.Interface {}

extension NetlifyContracts1.Sites.Plugins.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/sites"
        \.siteId
        "plugins"
        HTTP.Segments.Reserved<String>()
        HTTP.Body.json(NetlifyContracts1.Sites.Plugins.Request.Update.self)
    }
}

extension NetlifyContracts1.Sites.Plugins {
    public enum Request {}
}

extension NetlifyContracts1.Sites.Plugins.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var pinnedVersion: String?

        public init(pinnedVersion: String? = nil) {
            self.pinnedVersion = pinnedVersion
        }
    }
}
