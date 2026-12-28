public import Coder
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Netlify_Types

extension NetlifyContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sites: Sites.Interface, Sendable {
        public protocol Interface {
            var ssl: NetlifyContracts1.Sites.Ssl { get }
            var functions: NetlifyContracts1.Sites.Functions { get }
            var forms: NetlifyContracts1.Sites.Forms { get }
            var submissions: NetlifyContracts1.Sites.Submissions { get }
            var files: NetlifyContracts1.Sites.Files { get }
            var assets: NetlifyContracts1.Sites.Assets { get }
            var snippets: NetlifyContracts1.Sites.Snippets { get }
            var metadata: NetlifyContracts1.Sites.Metadata { get }
            var buildHooks: NetlifyContracts1.Sites.BuildHooks { get }
            var deploys: NetlifyContracts1.Sites.Deploys { get }
            var builds: NetlifyContracts1.Sites.Builds { get }
            var deployedBranches: NetlifyContracts1.Sites.DeployedBranches { get }
            var unlinkRepo: NetlifyContracts1.Sites.UnlinkRepo { get }
            var enable: NetlifyContracts1.Sites.Enable { get }
            var disable: NetlifyContracts1.Sites.Disable { get }
            var dns: NetlifyContracts1.Sites.Dns { get }
            var rollback: NetlifyContracts1.Sites.Rollback { get }
            var plugins: NetlifyContracts1.Sites.Plugins { get }
            var pluginRuns: NetlifyContracts1.Sites.PluginRuns { get }
            var serviceInstances: NetlifyContracts1.Sites.ServiceInstances { get }
            var services: NetlifyContracts1.Sites.Services { get }
            var identity: NetlifyContracts1.Sites.Identity { get }
            var trafficSplits: NetlifyContracts1.Sites.TrafficSplits { get }
            var devServers: NetlifyContracts1.Sites.DevServers { get }
            var devServerHooks: NetlifyContracts1.Sites.DevServerHooks { get }
            var agentRunnerHooks: NetlifyContracts1.Sites.AgentRunnerHooks { get }
            var aiGateway: NetlifyContracts1.Sites.AiGateway { get }
            var database: NetlifyContracts1.Sites.Database { get }
            var env: NetlifyContracts1.Sites.Env { get }
            func list(_ query: NetlifyContracts1.Sites.Request.ListQuery) async throws(Netlify.Failure) -> [Netlify.Site]
            func create(_ query: NetlifyContracts1.Sites.Request.CreateQuery, _ request: NetlifyContracts1.Sites.Request.Create) async throws(Netlify.Failure) -> Netlify.Site
            func get(siteId: String, _ query: NetlifyContracts1.Sites.Request.GetQuery) async throws(Netlify.Failure) -> Netlify.Site
            func update(siteId: String, _ request: NetlifyContracts1.Sites.Request.Update) async throws(Netlify.Failure) -> Netlify.Site
            func delete(siteId: String) async throws(Netlify.Failure)
            func list(accountSlug: String, _ query: NetlifyContracts1.Sites.Request.ListAccountSlugQuery) async throws(Netlify.Failure) -> [Netlify.Site]
            func createInTeam(
                accountSlug: String,
                _ query: NetlifyContracts1.Sites.Request.CreateInTeamQuery,
                _ request: NetlifyContracts1.Sites.Request.CreateInTeam
            ) async throws(Netlify.Failure) -> Netlify.Site
            func createAgentRunner(siteId: String, _ request: NetlifyContracts1.Sites.Request.CreateAgentRunner) async throws(Netlify.Failure) -> Netlify.AgentRunner
        }
    }
}

extension NetlifyContracts1.Sites: HTTP.Interface {}

extension NetlifyContracts1.Sites.ListQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/sites"
        HTTP.Query.form(NetlifyContracts1.Sites.Request.ListQuery.self)
    }
}

extension NetlifyContracts1.Sites.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/sites"
        HTTP.Query.form(NetlifyContracts1.Sites.Request.CreateQuery.self)
        HTTP.Body.json(NetlifyContracts1.Sites.Request.Create.self)
    }
}

extension NetlifyContracts1.Sites.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/sites"
        \.siteId
        HTTP.Query.form(NetlifyContracts1.Sites.Request.GetQuery.self)
    }
}

extension NetlifyContracts1.Sites.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/sites"
        \.siteId
        HTTP.Body.json(NetlifyContracts1.Sites.Request.Update.self)
    }
}

extension NetlifyContracts1.Sites.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/sites"
        \.siteId
    }
}

extension NetlifyContracts1.Sites.ListAccountSlug: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except(
            "api/v1/accounts/{}",
            "api/v1/agent_runners/{}",
            "api/v1/builds/{}",
            "api/v1/deploy_keys/{}",
            "api/v1/deploys/{}",
            "api/v1/dns_zones/{}",
            "api/v1/hooks/{}",
            "api/v1/services/{}",
            "api/v1/sites/{}",
            "api/v1/submissions/{}"
        )
        "api/v1"
        \.accountSlug
        "sites"
        HTTP.Query.form(NetlifyContracts1.Sites.Request.ListAccountSlugQuery.self)
    }
}

extension NetlifyContracts1.Sites.CreateInTeam: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1"
        \.accountSlug
        "sites"
        HTTP.Query.form(NetlifyContracts1.Sites.Request.CreateInTeamQuery.self)
        HTTP.Body.json(NetlifyContracts1.Sites.Request.CreateInTeam.self)
    }
}

extension NetlifyContracts1.Sites.CreateAgentRunner: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/sites"
        \.siteId
        "agent_runners"
        HTTP.Body.json(NetlifyContracts1.Sites.Request.CreateAgentRunner.self)
    }
}

extension NetlifyContracts1.Sites {
    public enum Request {}
}

extension NetlifyContracts1.Sites.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var name: String?
        public var filter: NetlifyContracts1.Sites.Request.ListQuery.Filter?
        public var page: Int32?
        public var perPage: Int32?

        public init(name: String? = nil, filter: NetlifyContracts1.Sites.Request.ListQuery.Filter? = nil, page: Int32? = nil, perPage: Int32? = nil) {
            self.name = name
            self.filter = filter
            self.page = page
            self.perPage = perPage
        }
    }
}

extension NetlifyContracts1.Sites.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form::Form.Coded {
        public var configureDns: Bool?

        public init(configureDns: Bool? = nil) {
            self.configureDns = configureDns
        }
    }
}

extension NetlifyContracts1.Sites.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var state: String?
        public var plan: String?
        public var name: String?
        public var customDomain: String?
        public var domainAliases: [String]?
        public var branchDeployCustomDomain: String?
        public var deployPreviewCustomDomain: String?
        public var password: String?
        public var notificationEmail: String?
        public var url: String?
        public var sslUrl: String?
        public var adminUrl: String?
        public var screenshotUrl: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var userId: String?
        public var sessionId: String?
        public var ssl: Bool?
        public var forceSsl: Bool?
        public var managedDns: Bool?
        public var deployUrl: String?
        public var publishedDeploy: Netlify.Deploy?
        public var accountId: String?
        public var accountName: String?
        public var accountSlug: String?
        public var gitProvider: String?
        public var deployHook: String?
        public var capabilities: [String: JSON]?
        public var processingSettings: NetlifyContracts1.Sites.Request.Create.ProcessingSettings?
        public var buildSettings: Netlify.RepoInfo?
        public var idDomain: String?
        public var defaultHooksData: NetlifyContracts1.Sites.Request.Create.DefaultHooksData?
        public var buildImage: String?
        public var prerender: String?
        public var functionsRegion: String?
        public var preventNonGitProdDeploys: Bool?
        public var repo: Netlify.RepoInfo?

        @inline(never)
        public init(
            id: String? = nil,
            state: String? = nil,
            plan: String? = nil,
            name: String? = nil,
            customDomain: String? = nil,
            domainAliases: [String]? = nil,
            branchDeployCustomDomain: String? = nil,
            deployPreviewCustomDomain: String? = nil,
            password: String? = nil,
            notificationEmail: String? = nil,
            url: String? = nil,
            sslUrl: String? = nil,
            adminUrl: String? = nil,
            screenshotUrl: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            userId: String? = nil,
            sessionId: String? = nil,
            ssl: Bool? = nil,
            forceSsl: Bool? = nil,
            managedDns: Bool? = nil,
            deployUrl: String? = nil,
            publishedDeploy: Netlify.Deploy? = nil,
            accountId: String? = nil,
            accountName: String? = nil,
            accountSlug: String? = nil,
            gitProvider: String? = nil,
            deployHook: String? = nil,
            capabilities: [String: JSON]? = nil,
            processingSettings: NetlifyContracts1.Sites.Request.Create.ProcessingSettings? = nil,
            buildSettings: Netlify.RepoInfo? = nil,
            idDomain: String? = nil,
            defaultHooksData: NetlifyContracts1.Sites.Request.Create.DefaultHooksData? = nil,
            buildImage: String? = nil,
            prerender: String? = nil,
            functionsRegion: String? = nil,
            preventNonGitProdDeploys: Bool? = nil,
            repo: Netlify.RepoInfo? = nil
        ) {
            self.id = id
            self.state = state
            self.plan = plan
            self.name = name
            self.customDomain = customDomain
            self.domainAliases = domainAliases
            self.branchDeployCustomDomain = branchDeployCustomDomain
            self.deployPreviewCustomDomain = deployPreviewCustomDomain
            self.password = password
            self.notificationEmail = notificationEmail
            self.url = url
            self.sslUrl = sslUrl
            self.adminUrl = adminUrl
            self.screenshotUrl = screenshotUrl
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.userId = userId
            self.sessionId = sessionId
            self.ssl = ssl
            self.forceSsl = forceSsl
            self.managedDns = managedDns
            self.deployUrl = deployUrl
            self.publishedDeploy = publishedDeploy
            self.accountId = accountId
            self.accountName = accountName
            self.accountSlug = accountSlug
            self.gitProvider = gitProvider
            self.deployHook = deployHook
            self.capabilities = capabilities
            self.processingSettings = processingSettings
            self.buildSettings = buildSettings
            self.idDomain = idDomain
            self.defaultHooksData = defaultHooksData
            self.buildImage = buildImage
            self.prerender = prerender
            self.functionsRegion = functionsRegion
            self.preventNonGitProdDeploys = preventNonGitProdDeploys
            self.repo = repo
        }
    }
}

extension NetlifyContracts1.Sites.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form::Form.Coded {
        public var featureFlags: String?

        public init(featureFlags: String? = nil) {
            self.featureFlags = featureFlags
        }
    }
}

extension NetlifyContracts1.Sites.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var state: String?
        public var plan: String?
        public var name: String?
        public var customDomain: String?
        public var domainAliases: [String]?
        public var branchDeployCustomDomain: String?
        public var deployPreviewCustomDomain: String?
        public var password: String?
        public var notificationEmail: String?
        public var url: String?
        public var sslUrl: String?
        public var adminUrl: String?
        public var screenshotUrl: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var userId: String?
        public var sessionId: String?
        public var ssl: Bool?
        public var forceSsl: Bool?
        public var managedDns: Bool?
        public var deployUrl: String?
        public var publishedDeploy: Netlify.Deploy?
        public var accountId: String?
        public var accountName: String?
        public var accountSlug: String?
        public var gitProvider: String?
        public var deployHook: String?
        public var capabilities: [String: JSON]?
        public var processingSettings: NetlifyContracts1.Sites.Request.Update.ProcessingSettings?
        public var buildSettings: Netlify.RepoInfo?
        public var idDomain: String?
        public var defaultHooksData: NetlifyContracts1.Sites.Request.Update.DefaultHooksData?
        public var buildImage: String?
        public var prerender: String?
        public var functionsRegion: String?
        public var preventNonGitProdDeploys: Bool?
        public var repo: Netlify.RepoInfo?

        @inline(never)
        public init(
            id: String? = nil,
            state: String? = nil,
            plan: String? = nil,
            name: String? = nil,
            customDomain: String? = nil,
            domainAliases: [String]? = nil,
            branchDeployCustomDomain: String? = nil,
            deployPreviewCustomDomain: String? = nil,
            password: String? = nil,
            notificationEmail: String? = nil,
            url: String? = nil,
            sslUrl: String? = nil,
            adminUrl: String? = nil,
            screenshotUrl: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            userId: String? = nil,
            sessionId: String? = nil,
            ssl: Bool? = nil,
            forceSsl: Bool? = nil,
            managedDns: Bool? = nil,
            deployUrl: String? = nil,
            publishedDeploy: Netlify.Deploy? = nil,
            accountId: String? = nil,
            accountName: String? = nil,
            accountSlug: String? = nil,
            gitProvider: String? = nil,
            deployHook: String? = nil,
            capabilities: [String: JSON]? = nil,
            processingSettings: NetlifyContracts1.Sites.Request.Update.ProcessingSettings? = nil,
            buildSettings: Netlify.RepoInfo? = nil,
            idDomain: String? = nil,
            defaultHooksData: NetlifyContracts1.Sites.Request.Update.DefaultHooksData? = nil,
            buildImage: String? = nil,
            prerender: String? = nil,
            functionsRegion: String? = nil,
            preventNonGitProdDeploys: Bool? = nil,
            repo: Netlify.RepoInfo? = nil
        ) {
            self.id = id
            self.state = state
            self.plan = plan
            self.name = name
            self.customDomain = customDomain
            self.domainAliases = domainAliases
            self.branchDeployCustomDomain = branchDeployCustomDomain
            self.deployPreviewCustomDomain = deployPreviewCustomDomain
            self.password = password
            self.notificationEmail = notificationEmail
            self.url = url
            self.sslUrl = sslUrl
            self.adminUrl = adminUrl
            self.screenshotUrl = screenshotUrl
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.userId = userId
            self.sessionId = sessionId
            self.ssl = ssl
            self.forceSsl = forceSsl
            self.managedDns = managedDns
            self.deployUrl = deployUrl
            self.publishedDeploy = publishedDeploy
            self.accountId = accountId
            self.accountName = accountName
            self.accountSlug = accountSlug
            self.gitProvider = gitProvider
            self.deployHook = deployHook
            self.capabilities = capabilities
            self.processingSettings = processingSettings
            self.buildSettings = buildSettings
            self.idDomain = idDomain
            self.defaultHooksData = defaultHooksData
            self.buildImage = buildImage
            self.prerender = prerender
            self.functionsRegion = functionsRegion
            self.preventNonGitProdDeploys = preventNonGitProdDeploys
            self.repo = repo
        }
    }
}

extension NetlifyContracts1.Sites.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListAccountSlugQuery: Hashable, Sendable, Form::Form.Coded {
        public var name: String?
        public var page: Int32?
        public var perPage: Int32?

        public init(name: String? = nil, page: Int32? = nil, perPage: Int32? = nil) {
            self.name = name
            self.page = page
            self.perPage = perPage
        }
    }
}

extension NetlifyContracts1.Sites.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct CreateInTeamQuery: Hashable, Sendable, Form::Form.Coded {
        public var configureDns: Bool?

        public init(configureDns: Bool? = nil) {
            self.configureDns = configureDns
        }
    }
}

extension NetlifyContracts1.Sites.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateInTeam: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var state: String?
        public var plan: String?
        public var name: String?
        public var customDomain: String?
        public var domainAliases: [String]?
        public var branchDeployCustomDomain: String?
        public var deployPreviewCustomDomain: String?
        public var password: String?
        public var notificationEmail: String?
        public var url: String?
        public var sslUrl: String?
        public var adminUrl: String?
        public var screenshotUrl: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var userId: String?
        public var sessionId: String?
        public var ssl: Bool?
        public var forceSsl: Bool?
        public var managedDns: Bool?
        public var deployUrl: String?
        public var publishedDeploy: Netlify.Deploy?
        public var accountId: String?
        public var accountName: String?
        public var accountSlug: String?
        public var gitProvider: String?
        public var deployHook: String?
        public var capabilities: [String: JSON]?
        public var processingSettings: NetlifyContracts1.Sites.Request.CreateInTeam.ProcessingSettings?
        public var buildSettings: Netlify.RepoInfo?
        public var idDomain: String?
        public var defaultHooksData: NetlifyContracts1.Sites.Request.CreateInTeam.DefaultHooksData?
        public var buildImage: String?
        public var prerender: String?
        public var functionsRegion: String?
        public var preventNonGitProdDeploys: Bool?
        public var repo: Netlify.RepoInfo?

        @inline(never)
        public init(
            id: String? = nil,
            state: String? = nil,
            plan: String? = nil,
            name: String? = nil,
            customDomain: String? = nil,
            domainAliases: [String]? = nil,
            branchDeployCustomDomain: String? = nil,
            deployPreviewCustomDomain: String? = nil,
            password: String? = nil,
            notificationEmail: String? = nil,
            url: String? = nil,
            sslUrl: String? = nil,
            adminUrl: String? = nil,
            screenshotUrl: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            userId: String? = nil,
            sessionId: String? = nil,
            ssl: Bool? = nil,
            forceSsl: Bool? = nil,
            managedDns: Bool? = nil,
            deployUrl: String? = nil,
            publishedDeploy: Netlify.Deploy? = nil,
            accountId: String? = nil,
            accountName: String? = nil,
            accountSlug: String? = nil,
            gitProvider: String? = nil,
            deployHook: String? = nil,
            capabilities: [String: JSON]? = nil,
            processingSettings: NetlifyContracts1.Sites.Request.CreateInTeam.ProcessingSettings? = nil,
            buildSettings: Netlify.RepoInfo? = nil,
            idDomain: String? = nil,
            defaultHooksData: NetlifyContracts1.Sites.Request.CreateInTeam.DefaultHooksData? = nil,
            buildImage: String? = nil,
            prerender: String? = nil,
            functionsRegion: String? = nil,
            preventNonGitProdDeploys: Bool? = nil,
            repo: Netlify.RepoInfo? = nil
        ) {
            self.id = id
            self.state = state
            self.plan = plan
            self.name = name
            self.customDomain = customDomain
            self.domainAliases = domainAliases
            self.branchDeployCustomDomain = branchDeployCustomDomain
            self.deployPreviewCustomDomain = deployPreviewCustomDomain
            self.password = password
            self.notificationEmail = notificationEmail
            self.url = url
            self.sslUrl = sslUrl
            self.adminUrl = adminUrl
            self.screenshotUrl = screenshotUrl
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.userId = userId
            self.sessionId = sessionId
            self.ssl = ssl
            self.forceSsl = forceSsl
            self.managedDns = managedDns
            self.deployUrl = deployUrl
            self.publishedDeploy = publishedDeploy
            self.accountId = accountId
            self.accountName = accountName
            self.accountSlug = accountSlug
            self.gitProvider = gitProvider
            self.deployHook = deployHook
            self.capabilities = capabilities
            self.processingSettings = processingSettings
            self.buildSettings = buildSettings
            self.idDomain = idDomain
            self.defaultHooksData = defaultHooksData
            self.buildImage = buildImage
            self.prerender = prerender
            self.functionsRegion = functionsRegion
            self.preventNonGitProdDeploys = preventNonGitProdDeploys
            self.repo = repo
        }
    }
}

extension NetlifyContracts1.Sites.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateAgentRunner: Hashable, Sendable, JSON.Coded {
        public var prompt: String
        public var branch: String?
        public var deployId: String?
        public var agent: String?
        public var model: String?
        public var effort: NetlifyContracts1.Sites.Request.CreateAgentRunner.Effort?
        public var mode: NetlifyContracts1.Sites.Request.CreateAgentRunner.Mode?

        public init(
            prompt: String,
            branch: String? = nil,
            deployId: String? = nil,
            agent: String? = nil,
            model: String? = nil,
            effort: NetlifyContracts1.Sites.Request.CreateAgentRunner.Effort? = nil,
            mode: NetlifyContracts1.Sites.Request.CreateAgentRunner.Mode? = nil
        ) {
            self.prompt = prompt
            self.branch = branch
            self.deployId = deployId
            self.agent = agent
            self.model = model
            self.effort = effort
            self.mode = mode
        }
    }
}

extension NetlifyContracts1.Sites.Request.ListQuery.Filter {
    public var description: String { rawValue }
}

extension NetlifyContracts1.Sites.Request.ListQuery {
    public enum Filter: String, Hashable, Sendable, Form::Form.Coded, CustomStringConvertible {
        case all
        case owner
        case guest
    }
}

extension NetlifyContracts1.Sites.Request.Create.ProcessingSettings {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Html: Hashable, Sendable, JSON.Coded {
        public var prettyUrls: Bool?

        public init(prettyUrls: Bool? = nil) {
            self.prettyUrls = prettyUrls
        }
    }
}

extension NetlifyContracts1.Sites.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProcessingSettings: Hashable, Sendable, JSON.Coded {
        public var html: NetlifyContracts1.Sites.Request.Create.ProcessingSettings.Html?

        public init(html: NetlifyContracts1.Sites.Request.Create.ProcessingSettings.Html? = nil) {
            self.html = html
        }
    }
}

extension NetlifyContracts1.Sites.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DefaultHooksData: Hashable, Sendable, JSON.Coded {
        public var accessToken: String?

        public init(accessToken: String? = nil) {
            self.accessToken = accessToken
        }
    }
}

extension NetlifyContracts1.Sites.Request.Update.ProcessingSettings {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Html: Hashable, Sendable, JSON.Coded {
        public var prettyUrls: Bool?

        public init(prettyUrls: Bool? = nil) {
            self.prettyUrls = prettyUrls
        }
    }
}

extension NetlifyContracts1.Sites.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProcessingSettings: Hashable, Sendable, JSON.Coded {
        public var html: NetlifyContracts1.Sites.Request.Update.ProcessingSettings.Html?

        public init(html: NetlifyContracts1.Sites.Request.Update.ProcessingSettings.Html? = nil) {
            self.html = html
        }
    }
}

extension NetlifyContracts1.Sites.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DefaultHooksData: Hashable, Sendable, JSON.Coded {
        public var accessToken: String?

        public init(accessToken: String? = nil) {
            self.accessToken = accessToken
        }
    }
}

extension NetlifyContracts1.Sites.Request.CreateInTeam.ProcessingSettings {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Html: Hashable, Sendable, JSON.Coded {
        public var prettyUrls: Bool?

        public init(prettyUrls: Bool? = nil) {
            self.prettyUrls = prettyUrls
        }
    }
}

extension NetlifyContracts1.Sites.Request.CreateInTeam {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProcessingSettings: Hashable, Sendable, JSON.Coded {
        public var html: NetlifyContracts1.Sites.Request.CreateInTeam.ProcessingSettings.Html?

        public init(html: NetlifyContracts1.Sites.Request.CreateInTeam.ProcessingSettings.Html? = nil) {
            self.html = html
        }
    }
}

extension NetlifyContracts1.Sites.Request.CreateInTeam {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DefaultHooksData: Hashable, Sendable, JSON.Coded {
        public var accessToken: String?

        public init(accessToken: String? = nil) {
            self.accessToken = accessToken
        }
    }
}

extension NetlifyContracts1.Sites.Request.CreateAgentRunner.Effort {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "low": .low
            case "medium": .medium
            case "high": .high
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .low: "low"
        case .medium: "medium"
        case .high: "high"
        case .other(let value): value
        }
    }
}

extension NetlifyContracts1.Sites.Request.CreateAgentRunner.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "normal": .normal
            case "ask": .ask
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .normal: "normal"
        case .ask: "ask"
        case .other(let value): value
        }
    }
}

extension NetlifyContracts1.Sites.Request.CreateAgentRunner {
    public enum Effort: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case medium
        case high
        case other(String)
    }
}

extension NetlifyContracts1.Sites.Request.CreateAgentRunner {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case normal
        case ask
        case other(String)
    }
}
