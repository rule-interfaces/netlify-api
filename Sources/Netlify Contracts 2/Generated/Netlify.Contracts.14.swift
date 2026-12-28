public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Netlify_Types

extension NetlifyContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Deploys: Deploys.Interface, Sendable {
        public protocol Interface {
            var validationsReport: NetlifyContracts2.Deploys.ValidationsReport { get }
            var files: NetlifyContracts2.Deploys.Files { get }
            var functions: NetlifyContracts2.Deploys.Functions { get }
            var server: NetlifyContracts2.Deploys.Server { get }
            var edgeFunctions: NetlifyContracts2.Deploys.EdgeFunctions { get }
            func cancel(deployId: String) async throws(Netlify.Failure) -> Netlify.Deploy
            func get(deployId: String) async throws(Netlify.Failure) -> Netlify.Deploy
            func delete(deployId: String) async throws(Netlify.Failure)
            func lock(deployId: String) async throws(Netlify.Failure) -> Netlify.Deploy
            func unlock(deployId: String) async throws(Netlify.Failure) -> Netlify.Deploy
            func createPluginRun(deployId: String, _ request: NetlifyContracts2.Deploys.Request.CreatePluginRun) async throws(Netlify.Failure) -> Netlify.PluginRun
        }
    }
}

extension NetlifyContracts2.Deploys: HTTP.Interface {}

extension NetlifyContracts2.Deploys.Cancel: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/deploys"
        \.deployId
        "cancel"
    }
}

extension NetlifyContracts2.Deploys.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/deploys"
        \.deployId
    }
}

extension NetlifyContracts2.Deploys.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/deploys"
        \.deployId
    }
}

extension NetlifyContracts2.Deploys.Lock: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/deploys"
        \.deployId
        "lock"
    }
}

extension NetlifyContracts2.Deploys.Unlock: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/deploys"
        \.deployId
        "unlock"
    }
}

extension NetlifyContracts2.Deploys.CreatePluginRun: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/deploys"
        \.deployId
        "plugin_runs"
        HTTP.Body.json(NetlifyContracts2.Deploys.Request.CreatePluginRun.self)
    }
}

extension NetlifyContracts2.Deploys {
    public enum Request {}
}

extension NetlifyContracts2.Deploys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreatePluginRun: Hashable, Sendable, JSON.Coded {
        public var package: String?
        public var version: String?
        public var state: String?
        public var reportingEvent: String?
        public var title: String?
        public var summary: String?
        public var text: String?

        public init(package: String? = nil, version: String? = nil, state: String? = nil, reportingEvent: String? = nil, title: String? = nil, summary: String? = nil, text: String? = nil) {
            self.package = package
            self.version = version
            self.state = state
            self.reportingEvent = reportingEvent
            self.title = title
            self.summary = summary
            self.text = text
        }
    }
}
