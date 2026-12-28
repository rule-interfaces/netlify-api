public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Netlify_Types

extension NetlifyContracts1.Sites.Database.Branch.Compute {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Settings: Settings.Interface, Sendable {
        public protocol Interface {
            func replace(
                siteId: String,
                branchId: String,
                _ request: NetlifyContracts1.Sites.Database.Branch.Compute.Settings.Request.Replace
            ) async throws(Netlify.Failure) -> Netlify.DatabaseComputeSettings
        }
    }
}

extension NetlifyContracts1.Sites.Database.Branch.Compute.Settings: HTTP.Interface {}

extension NetlifyContracts1.Sites.Database.Branch.Compute.Settings.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/sites"
        \.siteId
        "database/branch"
        \.branchId
        "compute/settings"
        HTTP.Body.json(NetlifyContracts1.Sites.Database.Branch.Compute.Settings.Request.Replace.self)
    }
}

extension NetlifyContracts1.Sites.Database.Branch.Compute.Settings {
    public enum Request {}
}

extension NetlifyContracts1.Sites.Database.Branch.Compute.Settings.Request {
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
