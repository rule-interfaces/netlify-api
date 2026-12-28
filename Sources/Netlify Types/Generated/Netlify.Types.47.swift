public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Netlify {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountMembership: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        public var slug: String?
        public var type: String?
        public var capabilities: Netlify.AccountMembership.Capabilities?
        public var billingName: String?
        public var billingEmail: String?
        public var billingDetails: String?
        public var billingPeriod: String?
        public var paymentMethodId: String?
        public var typeName: String?
        public var typeId: String?
        public var ownerIds: [String]?
        public var rolesAllowed: [String]?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: String? = nil,
            name: String? = nil,
            slug: String? = nil,
            type: String? = nil,
            capabilities: Netlify.AccountMembership.Capabilities? = nil,
            billingName: String? = nil,
            billingEmail: String? = nil,
            billingDetails: String? = nil,
            billingPeriod: String? = nil,
            paymentMethodId: String? = nil,
            typeName: String? = nil,
            typeId: String? = nil,
            ownerIds: [String]? = nil,
            rolesAllowed: [String]? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.name = name
            self.slug = slug
            self.type = type
            self.capabilities = capabilities
            self.billingName = billingName
            self.billingEmail = billingEmail
            self.billingDetails = billingDetails
            self.billingPeriod = billingPeriod
            self.paymentMethodId = paymentMethodId
            self.typeName = typeName
            self.typeId = typeId
            self.ownerIds = ownerIds
            self.rolesAllowed = rolesAllowed
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}

extension Netlify.AccountMembership {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Capabilities: Hashable, Sendable, JSON.Coded {
        public var sites: Netlify.AccountUsageCapability?
        public var collaborators: Netlify.AccountUsageCapability?

        public init(sites: Netlify.AccountUsageCapability? = nil, collaborators: Netlify.AccountUsageCapability? = nil) {
            self.sites = sites
            self.collaborators = collaborators
        }
    }
}
