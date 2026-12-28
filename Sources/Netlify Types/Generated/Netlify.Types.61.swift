public import JSON
public import JSON_Macros

extension Netlify {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DnsRecord: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var hostname: String?
        public var type: String?
        public var value: String?
        public var ttl: Int64?
        public var priority: Int64?
        public var dnsZoneId: String?
        public var siteId: String?
        public var flag: Int64?
        public var tag: String?
        public var managed: Bool?

        public init(
            id: String? = nil,
            hostname: String? = nil,
            type: String? = nil,
            value: String? = nil,
            ttl: Int64? = nil,
            priority: Int64? = nil,
            dnsZoneId: String? = nil,
            siteId: String? = nil,
            flag: Int64? = nil,
            tag: String? = nil,
            managed: Bool? = nil
        ) {
            self.id = id
            self.hostname = hostname
            self.type = type
            self.value = value
            self.ttl = ttl
            self.priority = priority
            self.dnsZoneId = dnsZoneId
            self.siteId = siteId
            self.flag = flag
            self.tag = tag
            self.managed = managed
        }
    }
}
