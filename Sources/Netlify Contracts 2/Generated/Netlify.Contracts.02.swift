public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Netlify_Types

extension NetlifyContracts2.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Env: Env.Interface, Sendable {
        public protocol Interface {
            var value: NetlifyContracts2.Accounts.Env.Value { get }
            func list(accountId: String, _ query: NetlifyContracts2.Accounts.Env.Request.ListQuery) async throws(Netlify.Failure) -> [Netlify.EnvVar]
            func create(
                accountId: String,
                _ query: NetlifyContracts2.Accounts.Env.Request.CreateQuery,
                _ request: [NetlifyContracts2.Accounts.Env.Request.CreateBody]
            ) async throws(Netlify.Failure) -> [Netlify.EnvVar]
            func get(accountId: String, key: String, _ query: NetlifyContracts2.Accounts.Env.Request.GetQuery) async throws(Netlify.Failure) -> Netlify.EnvVar
            func replace(
                accountId: String,
                key: String,
                _ query: NetlifyContracts2.Accounts.Env.Request.ReplaceQuery,
                _ request: NetlifyContracts2.Accounts.Env.Request.Replace
            ) async throws(Netlify.Failure) -> Netlify.EnvVar
            func update(
                accountId: String,
                key: String,
                _ query: NetlifyContracts2.Accounts.Env.Request.UpdateQuery,
                _ request: NetlifyContracts2.Accounts.Env.Request.Update
            ) async throws(Netlify.Failure) -> Netlify.EnvVar
            func delete(accountId: String, key: String, _ query: NetlifyContracts2.Accounts.Env.Request.DeleteQuery) async throws(Netlify.Failure)
        }
    }
}

extension NetlifyContracts2.Accounts.Env: HTTP.Interface {}

extension NetlifyContracts2.Accounts.Env.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/accounts"
        \.accountId
        "env"
        HTTP.Query.form(NetlifyContracts2.Accounts.Env.Request.ListQuery.self)
    }
}

extension NetlifyContracts2.Accounts.Env.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/accounts"
        \.accountId
        "env"
        HTTP.Query.form(NetlifyContracts2.Accounts.Env.Request.CreateQuery.self)
        HTTP.Body.json([NetlifyContracts2.Accounts.Env.Request.CreateBody].self)
    }
}

extension NetlifyContracts2.Accounts.Env.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/accounts"
        \.accountId
        "env"
        \.key
        HTTP.Query.form(NetlifyContracts2.Accounts.Env.Request.GetQuery.self)
    }
}

extension NetlifyContracts2.Accounts.Env.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/accounts"
        \.accountId
        "env"
        \.key
        HTTP.Query.form(NetlifyContracts2.Accounts.Env.Request.ReplaceQuery.self)
        HTTP.Body.json(NetlifyContracts2.Accounts.Env.Request.Replace.self)
    }
}

extension NetlifyContracts2.Accounts.Env.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/accounts"
        \.accountId
        "env"
        \.key
        HTTP.Query.form(NetlifyContracts2.Accounts.Env.Request.UpdateQuery.self)
        HTTP.Body.json(NetlifyContracts2.Accounts.Env.Request.Update.self)
    }
}

extension NetlifyContracts2.Accounts.Env.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/accounts"
        \.accountId
        "env"
        \.key
        HTTP.Query.form(NetlifyContracts2.Accounts.Env.Request.DeleteQuery.self)
    }
}

extension NetlifyContracts2.Accounts.Env {
    public enum Request {}
}

extension NetlifyContracts2.Accounts.Env.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var contextName: NetlifyContracts2.Accounts.Env.Request.ListQuery.ContextName?
        public var scope: NetlifyContracts2.Accounts.Env.Request.ListQuery.Scope?
        public var siteId: String?

        public init(contextName: NetlifyContracts2.Accounts.Env.Request.ListQuery.ContextName? = nil, scope: NetlifyContracts2.Accounts.Env.Request.ListQuery.Scope? = nil, siteId: String? = nil) {
            self.contextName = contextName
            self.scope = scope
            self.siteId = siteId
        }
    }
}

extension NetlifyContracts2.Accounts.Env.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form::Form.Coded {
        public var siteId: String?

        public init(siteId: String? = nil) {
            self.siteId = siteId
        }
    }
}

extension NetlifyContracts2.Accounts.Env.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateBody: Hashable, Sendable, JSON.Coded {
        public var key: String?
        public var scopes: [NetlifyContracts2.Accounts.Env.Request.CreateBody.Scopes]?
        public var values: [Netlify.EnvVarValue]?
        public var isSecret: Bool?

        public init(key: String? = nil, scopes: [NetlifyContracts2.Accounts.Env.Request.CreateBody.Scopes]? = nil, values: [Netlify.EnvVarValue]? = nil, isSecret: Bool? = nil) {
            self.key = key
            self.scopes = scopes
            self.values = values
            self.isSecret = isSecret
        }
    }
}

extension NetlifyContracts2.Accounts.Env.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        public var siteId: String?

        public init(siteId: String? = nil) {
            self.siteId = siteId
        }
    }
}

extension NetlifyContracts2.Accounts.Env.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form::Form.Coded {
        public var siteId: String?

        public init(siteId: String? = nil) {
            self.siteId = siteId
        }
    }
}

extension NetlifyContracts2.Accounts.Env.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var key: String?
        public var scopes: [NetlifyContracts2.Accounts.Env.Request.Replace.Scopes]?
        public var values: [Netlify.EnvVarValue]?
        public var isSecret: Bool?

        public init(key: String? = nil, scopes: [NetlifyContracts2.Accounts.Env.Request.Replace.Scopes]? = nil, values: [Netlify.EnvVarValue]? = nil, isSecret: Bool? = nil) {
            self.key = key
            self.scopes = scopes
            self.values = values
            self.isSecret = isSecret
        }
    }
}

extension NetlifyContracts2.Accounts.Env.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form::Form.Coded {
        public var siteId: String?

        public init(siteId: String? = nil) {
            self.siteId = siteId
        }
    }
}

extension NetlifyContracts2.Accounts.Env.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var context: NetlifyContracts2.Accounts.Env.Request.Update.Context?
        public var contextParameter: String?
        public var value: String?

        public init(context: NetlifyContracts2.Accounts.Env.Request.Update.Context? = nil, contextParameter: String? = nil, value: String? = nil) {
            self.context = context
            self.contextParameter = contextParameter
            self.value = value
        }
    }
}

extension NetlifyContracts2.Accounts.Env.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form::Form.Coded {
        public var siteId: String?

        public init(siteId: String? = nil) {
            self.siteId = siteId
        }
    }
}

extension NetlifyContracts2.Accounts.Env.Request.ListQuery.ContextName {
    public var description: String { rawValue }
}

extension NetlifyContracts2.Accounts.Env.Request.ListQuery.Scope {
    public var description: String { rawValue }
}

extension NetlifyContracts2.Accounts.Env.Request.ListQuery {
    public enum ContextName: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case all
        case dev
        case devServer = "dev-server"
        case branchDeploy = "branch-deploy"
        case deployPreview = "deploy-preview"
        case production
    }
}

extension NetlifyContracts2.Accounts.Env.Request.ListQuery {
    public enum Scope: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case builds
        case functions
        case runtime
        case postProcessing = "post-processing"
    }
}

extension NetlifyContracts2.Accounts.Env.Request.CreateBody.Scopes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "builds": .builds
            case "functions": .functions
            case "runtime": .runtime
            case "post-processing": .postProcessing
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .builds: "builds"
        case .functions: "functions"
        case .runtime: "runtime"
        case .postProcessing: "post-processing"
        case .other(let value): value
        }
    }
}

extension NetlifyContracts2.Accounts.Env.Request.CreateBody {
    public enum Scopes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case builds
        case functions
        case runtime
        case postProcessing
        case other(String)
    }
}

extension NetlifyContracts2.Accounts.Env.Request.Replace.Scopes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "builds": .builds
            case "functions": .functions
            case "runtime": .runtime
            case "post-processing": .postProcessing
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .builds: "builds"
        case .functions: "functions"
        case .runtime: "runtime"
        case .postProcessing: "post-processing"
        case .other(let value): value
        }
    }
}

extension NetlifyContracts2.Accounts.Env.Request.Replace {
    public enum Scopes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case builds
        case functions
        case runtime
        case postProcessing
        case other(String)
    }
}

extension NetlifyContracts2.Accounts.Env.Request.Update.Context {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "all": .all
            case "dev": .dev
            case "dev-server": .devServer
            case "branch-deploy": .branchDeploy
            case "deploy-preview": .deployPreview
            case "production": .production
            case "branch": .branch
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .all: "all"
        case .dev: "dev"
        case .devServer: "dev-server"
        case .branchDeploy: "branch-deploy"
        case .deployPreview: "deploy-preview"
        case .production: "production"
        case .branch: "branch"
        case .other(let value): value
        }
    }
}

extension NetlifyContracts2.Accounts.Env.Request.Update {
    public enum Context: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case dev
        case devServer
        case branchDeploy
        case deployPreview
        case production
        case branch
        case other(String)
    }
}
