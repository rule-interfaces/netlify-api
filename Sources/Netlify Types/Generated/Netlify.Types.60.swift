public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Netlify {
    @Coded(keys: .snake, nulls: .omitted)
    public struct User: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var uid: String?
        public var fullName: String?
        public var avatarUrl: String?
        public var email: String?
        public var affiliateId: String?
        public var siteCount: Int64?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var lastLogin: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var loginProviders: [String]?
        public var onboardingProgress: Netlify.User.OnboardingProgress?

        public init(
            id: String? = nil,
            uid: String? = nil,
            fullName: String? = nil,
            avatarUrl: String? = nil,
            email: String? = nil,
            affiliateId: String? = nil,
            siteCount: Int64? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lastLogin: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            loginProviders: [String]? = nil,
            onboardingProgress: Netlify.User.OnboardingProgress? = nil
        ) {
            self.id = id
            self.uid = uid
            self.fullName = fullName
            self.avatarUrl = avatarUrl
            self.email = email
            self.affiliateId = affiliateId
            self.siteCount = siteCount
            self.createdAt = createdAt
            self.lastLogin = lastLogin
            self.loginProviders = loginProviders
            self.onboardingProgress = onboardingProgress
        }
    }
}

extension Netlify.User {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OnboardingProgress: Hashable, Sendable, JSON.Coded {
        public var slides: String?

        public init(slides: String? = nil) {
            self.slides = slides
        }
    }
}
