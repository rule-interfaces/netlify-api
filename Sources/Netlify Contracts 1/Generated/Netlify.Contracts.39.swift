public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Netlify_Types

extension NetlifyContracts1.Sites.Database.Compute {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Settings: Settings.Interface, Sendable {
        public protocol Interface {
            func get(siteId: String) async throws(Netlify.Failure) -> Netlify.DatabaseComputeSettings
            func replace(siteId: String, _ request: NetlifyContracts1.Sites.Database.Compute.Settings.Request.Replace) async throws(Netlify.Failure) -> Netlify.DatabaseComputeSettings
            func delete(siteId: String) async throws(Netlify.Failure)
        }
    }
}

extension NetlifyContracts1.Sites.Database.Compute.Settings: HTTP.Interface {}

extension NetlifyContracts1.Sites.Database.Compute.Settings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/sites"
        \.siteId
        "database/compute/settings"
    }
}

extension NetlifyContracts1.Sites.Database.Compute.Settings.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/sites"
        \.siteId
        "database/compute/settings"
        HTTP.Body.json(NetlifyContracts1.Sites.Database.Compute.Settings.Request.Replace.self)
    }
}

extension NetlifyContracts1.Sites.Database.Compute.Settings.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/sites"
        \.siteId
        "database/compute/settings"
    }
}

extension NetlifyContracts1.Sites.Database.Compute.Settings {
    public enum Request {}
}

extension NetlifyContracts1.Sites.Database.Compute.Settings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var minCu: Double?
        public var maxCu: Double?
        public var sleepTimeoutSeconds: Int64?

        public init(minCu: Double? = nil, maxCu: Double? = nil, sleepTimeoutSeconds: Int64? = nil) {
            self.minCu = minCu
            self.maxCu = maxCu
            self.sleepTimeoutSeconds = sleepTimeoutSeconds
        }
    }
}
