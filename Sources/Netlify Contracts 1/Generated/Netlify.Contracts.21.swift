public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Netlify_Types

extension NetlifyContracts1.Sites.PluginRuns {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Latest: Latest.Interface, Sendable {
        public protocol Interface {
            func list(siteId: String, _ query: NetlifyContracts1.Sites.PluginRuns.Latest.Request.ListQuery) async throws(Netlify.Failure) -> [Netlify.PluginRun]
        }
    }
}

extension NetlifyContracts1.Sites.PluginRuns.Latest: HTTP.Interface {}

extension NetlifyContracts1.Sites.PluginRuns.Latest.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/sites"
        \.siteId
        "plugin_runs/latest"
        HTTP.Query.form(NetlifyContracts1.Sites.PluginRuns.Latest.Request.ListQuery.self)
    }
}

extension NetlifyContracts1.Sites.PluginRuns.Latest {
    public enum Request {}
}

extension NetlifyContracts1.Sites.PluginRuns.Latest.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var packages: Netlify.Joined<String>
        public var state: String?

        public init(packages: Netlify.Joined<String>, state: String? = nil) {
            self.packages = packages
            self.state = state
        }
    }
}
