public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Netlify {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Site: Hashable, Sendable, JSON.Coded {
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
        public var processingSettings: Netlify.Site.ProcessingSettings?
        public var buildSettings: Netlify.RepoInfo?
        public var idDomain: String?
        public var defaultHooksData: Netlify.Site.DefaultHooksData?
        public var buildImage: String?
        public var prerender: String?
        public var functionsRegion: String?
        public var preventNonGitProdDeploys: Bool?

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
            processingSettings: Netlify.Site.ProcessingSettings? = nil,
            buildSettings: Netlify.RepoInfo? = nil,
            idDomain: String? = nil,
            defaultHooksData: Netlify.Site.DefaultHooksData? = nil,
            buildImage: String? = nil,
            prerender: String? = nil,
            functionsRegion: String? = nil,
            preventNonGitProdDeploys: Bool? = nil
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
        }
    }
}

extension Netlify.Site.ProcessingSettings {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Html: Hashable, Sendable, JSON.Coded {
        public var prettyUrls: Bool?

        public init(prettyUrls: Bool? = nil) {
            self.prettyUrls = prettyUrls
        }
    }
}

extension Netlify.Site {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProcessingSettings: Hashable, Sendable, JSON.Coded {
        public var html: Netlify.Site.ProcessingSettings.Html?

        public init(html: Netlify.Site.ProcessingSettings.Html? = nil) {
            self.html = html
        }
    }
}

extension Netlify.Site {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DefaultHooksData: Hashable, Sendable, JSON.Coded {
        public var accessToken: String?

        public init(accessToken: String? = nil) {
            self.accessToken = accessToken
        }
    }
}
