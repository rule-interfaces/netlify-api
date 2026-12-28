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

extension NetlifyContracts1.Sites {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Env: Env.Interface, Sendable {
        public protocol Interface {
            func list(siteId: String, _ query: NetlifyContracts1.Sites.Env.Request.ListQuery) async throws(Netlify.Failure) -> [Netlify.EnvVar]
        }
    }
}

extension NetlifyContracts1.Sites.Env: HTTP.Interface {}

extension NetlifyContracts1.Sites.Env.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/sites"
        \.siteId
        "env"
        HTTP.Query.form(NetlifyContracts1.Sites.Env.Request.ListQuery.self)
    }
}

extension NetlifyContracts1.Sites.Env {
    public enum Request {}
}

extension NetlifyContracts1.Sites.Env.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var contextName: NetlifyContracts1.Sites.Env.Request.ListQuery.ContextName?
        public var scope: NetlifyContracts1.Sites.Env.Request.ListQuery.Scope?

        public init(contextName: NetlifyContracts1.Sites.Env.Request.ListQuery.ContextName? = nil, scope: NetlifyContracts1.Sites.Env.Request.ListQuery.Scope? = nil) {
            self.contextName = contextName
            self.scope = scope
        }
    }
}

extension NetlifyContracts1.Sites.Env.Request.ListQuery.ContextName {
    public var description: String { rawValue }
}

extension NetlifyContracts1.Sites.Env.Request.ListQuery.Scope {
    public var description: String { rawValue }
}

extension NetlifyContracts1.Sites.Env.Request.ListQuery {
    public enum ContextName: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case all
        case dev
        case devServer = "dev-server"
        case branchDeploy = "branch-deploy"
        case deployPreview = "deploy-preview"
        case production
    }
}

extension NetlifyContracts1.Sites.Env.Request.ListQuery {
    public enum Scope: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case builds
        case functions
        case runtime
        case postProcessing = "post_processing"
    }
}
