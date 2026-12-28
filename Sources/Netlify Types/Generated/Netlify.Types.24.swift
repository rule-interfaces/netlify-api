public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Netlify {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IdentityUser: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var email: String?
        public var aud: String?
        public var role: String?
        public var confirmedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var invitedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var confirmationSentAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var recoverySentAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var emailChangeSentAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var lastSignInAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var appMetadata: Netlify.IdentityUser.AppMetadata?
        public var userMetadata: JSON?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: String? = nil,
            email: String? = nil,
            aud: String? = nil,
            role: String? = nil,
            confirmedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            invitedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            confirmationSentAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            recoverySentAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            emailChangeSentAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lastSignInAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            appMetadata: Netlify.IdentityUser.AppMetadata? = nil,
            userMetadata: JSON? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.email = email
            self.aud = aud
            self.role = role
            self.confirmedAt = confirmedAt
            self.invitedAt = invitedAt
            self.confirmationSentAt = confirmationSentAt
            self.recoverySentAt = recoverySentAt
            self.emailChangeSentAt = emailChangeSentAt
            self.lastSignInAt = lastSignInAt
            self.appMetadata = appMetadata
            self.userMetadata = userMetadata
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}

extension Netlify.IdentityUser {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppMetadata: Hashable, Sendable, JSON.Coded {
        public var provider: String?
        public var roles: [String]?

        public init(provider: String? = nil, roles: [String]? = nil) {
            self.provider = provider
            self.roles = roles
        }
    }
}
