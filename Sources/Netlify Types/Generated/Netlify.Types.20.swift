public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Netlify {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DnsZone: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        public var errors: [String]?
        public var supportedRecordTypes: [String]?
        public var userId: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var records: [Netlify.DnsRecord]?
        public var dnsServers: [String]?
        public var accountId: String?
        public var siteId: String?
        public var accountSlug: String?
        public var accountName: String?
        public var domain: String?
        public var ipv6Enabled: Bool?
        public var dedicated: Bool?

        public init(
            id: String? = nil,
            name: String? = nil,
            errors: [String]? = nil,
            supportedRecordTypes: [String]? = nil,
            userId: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            records: [Netlify.DnsRecord]? = nil,
            dnsServers: [String]? = nil,
            accountId: String? = nil,
            siteId: String? = nil,
            accountSlug: String? = nil,
            accountName: String? = nil,
            domain: String? = nil,
            ipv6Enabled: Bool? = nil,
            dedicated: Bool? = nil
        ) {
            self.id = id
            self.name = name
            self.errors = errors
            self.supportedRecordTypes = supportedRecordTypes
            self.userId = userId
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.records = records
            self.dnsServers = dnsServers
            self.accountId = accountId
            self.siteId = siteId
            self.accountSlug = accountSlug
            self.accountName = accountName
            self.domain = domain
            self.ipv6Enabled = ipv6Enabled
            self.dedicated = dedicated
        }
    }
}
