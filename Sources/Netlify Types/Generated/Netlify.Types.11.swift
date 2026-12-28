public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Netlify {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Deploy: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var siteId: String?
        public var userId: String?
        public var buildId: String?
        public var state: String?
        public var name: String?
        public var url: String?
        public var sslUrl: String?
        public var adminUrl: String?
        public var deployUrl: String?
        public var deploySslUrl: String?
        public var screenshotUrl: String?
        public var reviewId: Int64?
        public var draft: Bool?
        public var required: [String]?
        public var requiredFunctions: [String]?
        public var requiredEdgeFunctions: [String]?
        public var requiredServer: [String]?
        public var errorMessage: String?
        public var branch: String?
        public var commitRef: String?
        public var commitUrl: String?
        public var skipped: Bool?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var publishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var title: String?
        public var context: String?
        public var locked: Bool?
        public var reviewUrl: String?
        public var framework: String?
        public var skewProtectionToken: String?
        public var functionSchedules: [Netlify.FunctionSchedule]?
        public var functionsRegion: String?
        public var functionsRegionOverrides: [Netlify.Deploy.FunctionsRegionOverrides]?

        public init(
            id: String? = nil,
            siteId: String? = nil,
            userId: String? = nil,
            buildId: String? = nil,
            state: String? = nil,
            name: String? = nil,
            url: String? = nil,
            sslUrl: String? = nil,
            adminUrl: String? = nil,
            deployUrl: String? = nil,
            deploySslUrl: String? = nil,
            screenshotUrl: String? = nil,
            reviewId: Int64? = nil,
            draft: Bool? = nil,
            required: [String]? = nil,
            requiredFunctions: [String]? = nil,
            requiredEdgeFunctions: [String]? = nil,
            requiredServer: [String]? = nil,
            errorMessage: String? = nil,
            branch: String? = nil,
            commitRef: String? = nil,
            commitUrl: String? = nil,
            skipped: Bool? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            publishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            title: String? = nil,
            context: String? = nil,
            locked: Bool? = nil,
            reviewUrl: String? = nil,
            framework: String? = nil,
            skewProtectionToken: String? = nil,
            functionSchedules: [Netlify.FunctionSchedule]? = nil,
            functionsRegion: String? = nil,
            functionsRegionOverrides: [Netlify.Deploy.FunctionsRegionOverrides]? = nil
        ) {
            self.id = id
            self.siteId = siteId
            self.userId = userId
            self.buildId = buildId
            self.state = state
            self.name = name
            self.url = url
            self.sslUrl = sslUrl
            self.adminUrl = adminUrl
            self.deployUrl = deployUrl
            self.deploySslUrl = deploySslUrl
            self.screenshotUrl = screenshotUrl
            self.reviewId = reviewId
            self.draft = draft
            self.required = required
            self.requiredFunctions = requiredFunctions
            self.requiredEdgeFunctions = requiredEdgeFunctions
            self.requiredServer = requiredServer
            self.errorMessage = errorMessage
            self.branch = branch
            self.commitRef = commitRef
            self.commitUrl = commitUrl
            self.skipped = skipped
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.publishedAt = publishedAt
            self.title = title
            self.context = context
            self.locked = locked
            self.reviewUrl = reviewUrl
            self.framework = framework
            self.skewProtectionToken = skewProtectionToken
            self.functionSchedules = functionSchedules
            self.functionsRegion = functionsRegion
            self.functionsRegionOverrides = functionsRegionOverrides
        }
    }
}

extension Netlify.Deploy {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FunctionsRegionOverrides: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var region: String?

        public init(name: String? = nil, region: String? = nil) {
            self.name = name
            self.region = region
        }
    }
}
