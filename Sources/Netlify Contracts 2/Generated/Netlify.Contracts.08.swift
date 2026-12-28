public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Netlify_Types

extension NetlifyContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Purge: Purge.Interface, Sendable {
        public protocol Interface {
            func create(_ request: NetlifyContracts2.Purge.Request.Create) async throws(Netlify.Failure)
        }
    }
}

extension NetlifyContracts2.Purge: HTTP.Interface {}

extension NetlifyContracts2.Purge.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/purge"
        HTTP.Body.json(NetlifyContracts2.Purge.Request.Create.self)
    }
}

extension NetlifyContracts2.Purge {
    public enum Request {}
}

extension NetlifyContracts2.Purge.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var siteId: String?
        public var siteSlug: String?
        public var cacheTags: [String]?

        public init(siteId: String? = nil, siteSlug: String? = nil, cacheTags: [String]? = nil) {
            self.siteId = siteId
            self.siteSlug = siteSlug
            self.cacheTags = cacheTags
        }
    }
}
