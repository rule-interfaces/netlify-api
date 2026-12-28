public import Byte
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Netlify_Types

extension NetlifyContracts1.Sites {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Deploys: Deploys.Interface, Sendable {
        public protocol Interface {
            func list(siteId: String, _ query: NetlifyContracts1.Sites.Deploys.Request.ListQuery) async throws(Netlify.Failure) -> [Netlify.Deploy]
            func create(
                siteId: String,
                _ query: NetlifyContracts1.Sites.Deploys.Request.CreateQuery,
                _ request: NetlifyContracts1.Sites.Deploys.Request.Create
            ) async throws(Netlify.Failure) -> Netlify.Deploy
            func get(siteId: String, deployId: String) async throws(Netlify.Failure) -> Netlify.Deploy
            func update(
                siteId: String,
                deployId: String,
                _ query: NetlifyContracts1.Sites.Deploys.Request.UpdateQuery,
                _ request: NetlifyContracts1.Sites.Deploys.Request.Update
            ) async throws(Netlify.Failure) -> Netlify.Deploy
            func delete(siteId: String, deployId: String) async throws(Netlify.Failure)
            func restore(siteId: String, deployId: String) async throws(Netlify.Failure) -> Netlify.Deploy
            func createZip(siteId: String, _ query: NetlifyContracts1.Sites.Deploys.Request.CreateZipQuery, _ request: [Byte]) async throws(Netlify.Failure) -> Netlify.Deploy
        }
    }
}

extension NetlifyContracts1.Sites.Deploys: HTTP.Interface {}

extension NetlifyContracts1.Sites.Deploys.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/sites"
        \.siteId
        "deploys"
        HTTP.Query.form(NetlifyContracts1.Sites.Deploys.Request.ListQuery.self)
    }
}

extension NetlifyContracts1.Sites.Deploys.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/sites"
        \.siteId
        "deploys"
        HTTP.Query.form(NetlifyContracts1.Sites.Deploys.Request.CreateQuery.self)
        HTTP.Body.json(NetlifyContracts1.Sites.Deploys.Request.Create.self)
    }
}

extension NetlifyContracts1.Sites.Deploys.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/sites"
        \.siteId
        "deploys"
        \.deployId
    }
}

extension NetlifyContracts1.Sites.Deploys.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/sites"
        \.siteId
        "deploys"
        \.deployId
        HTTP.Query.form(NetlifyContracts1.Sites.Deploys.Request.UpdateQuery.self)
        HTTP.Body.json(NetlifyContracts1.Sites.Deploys.Request.Update.self)
    }
}

extension NetlifyContracts1.Sites.Deploys.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/sites"
        \.siteId
        "deploys"
        \.deployId
    }
}

extension NetlifyContracts1.Sites.Deploys.Restore: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/sites"
        \.siteId
        "deploys"
        \.deployId
        "restore"
    }
}

extension NetlifyContracts1.Sites.Deploys.CreateZip: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/sites"
        \.siteId
        "deploys"
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "Content-Type"), .init(unchecked: "application/zip"))
        HTTP.Query.form(NetlifyContracts1.Sites.Deploys.Request.CreateZipQuery.self)
        HTTP.Body.Coded(HTTP.Body.Octets(type: "application", subtype: "zip"))
    }
}

extension NetlifyContracts1.Sites.Deploys {
    public enum Request {}
}

extension NetlifyContracts1.Sites.Deploys.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("deploy-previews")
        public var deployPreviews: Bool?
        public var production: Bool?
        public var state: NetlifyContracts1.Sites.Deploys.Request.ListQuery.State?
        public var branch: String?
        @Named("latest-published")
        public var latestPublished: Bool?
        public var page: Int32?
        public var perPage: Int32?

        public init(
            deployPreviews: Bool? = nil,
            production: Bool? = nil,
            state: NetlifyContracts1.Sites.Deploys.Request.ListQuery.State? = nil,
            branch: String? = nil,
            latestPublished: Bool? = nil,
            page: Int32? = nil,
            perPage: Int32? = nil
        ) {
            self.deployPreviews = deployPreviews
            self.production = production
            self.state = state
            self.branch = branch
            self.latestPublished = latestPublished
            self.page = page
            self.perPage = perPage
        }
    }
}

extension NetlifyContracts1.Sites.Deploys.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form::Form.Coded {
        @Named("deploy-previews")
        public var deployPreviews: Bool?
        public var production: Bool?
        public var state: NetlifyContracts1.Sites.Deploys.Request.CreateQuery.State?
        public var branch: String?
        @Named("latest-published")
        public var latestPublished: Bool?
        public var title: String?

        public init(
            deployPreviews: Bool? = nil,
            production: Bool? = nil,
            state: NetlifyContracts1.Sites.Deploys.Request.CreateQuery.State? = nil,
            branch: String? = nil,
            latestPublished: Bool? = nil,
            title: String? = nil
        ) {
            self.deployPreviews = deployPreviews
            self.production = production
            self.state = state
            self.branch = branch
            self.latestPublished = latestPublished
            self.title = title
        }
    }
}

extension NetlifyContracts1.Sites.Deploys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var files: [String: String]?
        public var zip: String?
        public var draft: Bool?
        public var async: Bool?
        public var functions: [String: String]?
        public var edgeFunctions: [String: String]?
        public var server: NetlifyContracts1.Sites.Deploys.Request.Create.Server?
        public var functionSchedules: [Netlify.FunctionSchedule]?
        public var functionsConfig: [String: Netlify.FunctionConfig]?
        public var branch: String?
        public var framework: String?
        public var frameworkVersion: String?
        public var environment: [Netlify.DeployEnvironmentVariable]?

        public init(
            files: [String: String]? = nil,
            zip: String? = nil,
            draft: Bool? = nil,
            async: Bool? = nil,
            functions: [String: String]? = nil,
            edgeFunctions: [String: String]? = nil,
            server: NetlifyContracts1.Sites.Deploys.Request.Create.Server? = nil,
            functionSchedules: [Netlify.FunctionSchedule]? = nil,
            functionsConfig: [String: Netlify.FunctionConfig]? = nil,
            branch: String? = nil,
            framework: String? = nil,
            frameworkVersion: String? = nil,
            environment: [Netlify.DeployEnvironmentVariable]? = nil
        ) {
            self.files = files
            self.zip = zip
            self.draft = draft
            self.async = async
            self.functions = functions
            self.edgeFunctions = edgeFunctions
            self.server = server
            self.functionSchedules = functionSchedules
            self.functionsConfig = functionsConfig
            self.branch = branch
            self.framework = framework
            self.frameworkVersion = frameworkVersion
            self.environment = environment
        }
    }
}

extension NetlifyContracts1.Sites.Deploys.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form::Form.Coded {
        public var commitRef: String?

        public init(commitRef: String? = nil) {
            self.commitRef = commitRef
        }
    }
}

extension NetlifyContracts1.Sites.Deploys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var files: [String: String]?
        public var zip: String?
        public var draft: Bool?
        public var async: Bool?
        public var functions: [String: String]?
        public var edgeFunctions: [String: String]?
        public var server: NetlifyContracts1.Sites.Deploys.Request.Update.Server?
        public var functionSchedules: [Netlify.FunctionSchedule]?
        public var functionsConfig: [String: Netlify.FunctionConfig]?
        public var branch: String?
        public var framework: String?
        public var frameworkVersion: String?
        public var environment: [Netlify.DeployEnvironmentVariable]?

        public init(
            files: [String: String]? = nil,
            zip: String? = nil,
            draft: Bool? = nil,
            async: Bool? = nil,
            functions: [String: String]? = nil,
            edgeFunctions: [String: String]? = nil,
            server: NetlifyContracts1.Sites.Deploys.Request.Update.Server? = nil,
            functionSchedules: [Netlify.FunctionSchedule]? = nil,
            functionsConfig: [String: Netlify.FunctionConfig]? = nil,
            branch: String? = nil,
            framework: String? = nil,
            frameworkVersion: String? = nil,
            environment: [Netlify.DeployEnvironmentVariable]? = nil
        ) {
            self.files = files
            self.zip = zip
            self.draft = draft
            self.async = async
            self.functions = functions
            self.edgeFunctions = edgeFunctions
            self.server = server
            self.functionSchedules = functionSchedules
            self.functionsConfig = functionsConfig
            self.branch = branch
            self.framework = framework
            self.frameworkVersion = frameworkVersion
            self.environment = environment
        }
    }
}

extension NetlifyContracts1.Sites.Deploys.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct CreateZipQuery: Hashable, Sendable, Form::Form.Coded {
        public var title: String?

        public init(title: String? = nil) {
            self.title = title
        }
    }
}

extension NetlifyContracts1.Sites.Deploys.Request.ListQuery.State {
    public var description: String { rawValue }
}

extension NetlifyContracts1.Sites.Deploys.Request.ListQuery {
    public enum State: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case new
        case pendingReview = "pending_review"
        case accepted
        case rejected
        case enqueued
        case building
        case uploading
        case uploaded
        case preparing
        case prepared
        case processing
        case processed
        case ready
        case error
        case retrying
    }
}

extension NetlifyContracts1.Sites.Deploys.Request.CreateQuery.State {
    public var description: String { rawValue }
}

extension NetlifyContracts1.Sites.Deploys.Request.CreateQuery {
    public enum State: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case new
        case pendingReview = "pending_review"
        case accepted
        case rejected
        case enqueued
        case building
        case uploading
        case uploaded
        case preparing
        case prepared
        case processing
        case processed
        case ready
        case error
        case retrying
    }
}

extension NetlifyContracts1.Sites.Deploys.Request.Create.Server.InstanceSize {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "small": .small
            case "medium": .medium
            case "large": .large
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .small: "small"
        case .medium: "medium"
        case .large: "large"
        case .other(let value): value
        }
    }
}

extension NetlifyContracts1.Sites.Deploys.Request.Create.Server {
    public enum InstanceSize: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case small
        case medium
        case large
        case other(String)
    }
}

extension NetlifyContracts1.Sites.Deploys.Request.Create.Server {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Scale: Hashable, Sendable, JSON.Coded {
        public var min: Int64?
        public var max: Int64?

        public init(min: Int64? = nil, max: Int64? = nil) {
            self.min = min
            self.max = max
        }
    }
}

extension NetlifyContracts1.Sites.Deploys.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Server: Hashable, Sendable, JSON.Coded {
        public var sha: String
        public var region: String?
        public var instanceSize: NetlifyContracts1.Sites.Deploys.Request.Create.Server.InstanceSize?
        public var routes: [Netlify.FunctionRoute]?
        public var excludedRoutes: [Netlify.ExcludedFunctionRoute]?
        public var runtimeVersion: String?
        public var generator: String?
        public var scale: NetlifyContracts1.Sites.Deploys.Request.Create.Server.Scale?
        public var stickySessions: Bool?

        public init(
            sha: String,
            region: String? = nil,
            instanceSize: NetlifyContracts1.Sites.Deploys.Request.Create.Server.InstanceSize? = nil,
            routes: [Netlify.FunctionRoute]? = nil,
            excludedRoutes: [Netlify.ExcludedFunctionRoute]? = nil,
            runtimeVersion: String? = nil,
            generator: String? = nil,
            scale: NetlifyContracts1.Sites.Deploys.Request.Create.Server.Scale? = nil,
            stickySessions: Bool? = nil
        ) {
            self.sha = sha
            self.region = region
            self.instanceSize = instanceSize
            self.routes = routes
            self.excludedRoutes = excludedRoutes
            self.runtimeVersion = runtimeVersion
            self.generator = generator
            self.scale = scale
            self.stickySessions = stickySessions
        }
    }
}

extension NetlifyContracts1.Sites.Deploys.Request.Update.Server.InstanceSize {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "small": .small
            case "medium": .medium
            case "large": .large
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .small: "small"
        case .medium: "medium"
        case .large: "large"
        case .other(let value): value
        }
    }
}

extension NetlifyContracts1.Sites.Deploys.Request.Update.Server {
    public enum InstanceSize: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case small
        case medium
        case large
        case other(String)
    }
}

extension NetlifyContracts1.Sites.Deploys.Request.Update.Server {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Scale: Hashable, Sendable, JSON.Coded {
        public var min: Int64?
        public var max: Int64?

        public init(min: Int64? = nil, max: Int64? = nil) {
            self.min = min
            self.max = max
        }
    }
}

extension NetlifyContracts1.Sites.Deploys.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Server: Hashable, Sendable, JSON.Coded {
        public var sha: String
        public var region: String?
        public var instanceSize: NetlifyContracts1.Sites.Deploys.Request.Update.Server.InstanceSize?
        public var routes: [Netlify.FunctionRoute]?
        public var excludedRoutes: [Netlify.ExcludedFunctionRoute]?
        public var runtimeVersion: String?
        public var generator: String?
        public var scale: NetlifyContracts1.Sites.Deploys.Request.Update.Server.Scale?
        public var stickySessions: Bool?

        public init(
            sha: String,
            region: String? = nil,
            instanceSize: NetlifyContracts1.Sites.Deploys.Request.Update.Server.InstanceSize? = nil,
            routes: [Netlify.FunctionRoute]? = nil,
            excludedRoutes: [Netlify.ExcludedFunctionRoute]? = nil,
            runtimeVersion: String? = nil,
            generator: String? = nil,
            scale: NetlifyContracts1.Sites.Deploys.Request.Update.Server.Scale? = nil,
            stickySessions: Bool? = nil
        ) {
            self.sha = sha
            self.region = region
            self.instanceSize = instanceSize
            self.routes = routes
            self.excludedRoutes = excludedRoutes
            self.runtimeVersion = runtimeVersion
            self.generator = generator
            self.scale = scale
            self.stickySessions = stickySessions
        }
    }
}
