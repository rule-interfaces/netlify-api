public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Netlify_Types

extension NetlifyContracts2.DnsZones {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DnsRecords: DnsRecords.Interface, Sendable {
        public protocol Interface {
            func list(zoneId: String) async throws(Netlify.Failure) -> [Netlify.DnsRecord]
            func create(zoneId: String, _ request: NetlifyContracts2.DnsZones.DnsRecords.Request.Create) async throws(Netlify.Failure) -> Netlify.DnsRecord
            func get(zoneId: String, dnsRecordId: String) async throws(Netlify.Failure) -> Netlify.DnsRecord
            func delete(zoneId: String, dnsRecordId: String) async throws(Netlify.Failure)
        }
    }
}

extension NetlifyContracts2.DnsZones.DnsRecords: HTTP.Interface {}

extension NetlifyContracts2.DnsZones.DnsRecords.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/dns_zones"
        \.zoneId
        "dns_records"
    }
}

extension NetlifyContracts2.DnsZones.DnsRecords.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/dns_zones"
        \.zoneId
        "dns_records"
        HTTP.Body.json(NetlifyContracts2.DnsZones.DnsRecords.Request.Create.self)
    }
}

extension NetlifyContracts2.DnsZones.DnsRecords.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/dns_zones"
        \.zoneId
        "dns_records"
        \.dnsRecordId
    }
}

extension NetlifyContracts2.DnsZones.DnsRecords.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/dns_zones"
        \.zoneId
        "dns_records"
        \.dnsRecordId
    }
}

extension NetlifyContracts2.DnsZones.DnsRecords {
    public enum Request {}
}

extension NetlifyContracts2.DnsZones.DnsRecords.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var hostname: String?
        public var value: String?
        public var ttl: Int64?
        public var priority: Int64?
        public var weight: Int64?
        public var port: Int64?
        public var flag: Int64?
        public var tag: String?

        public init(
            type: String? = nil,
            hostname: String? = nil,
            value: String? = nil,
            ttl: Int64? = nil,
            priority: Int64? = nil,
            weight: Int64? = nil,
            port: Int64? = nil,
            flag: Int64? = nil,
            tag: String? = nil
        ) {
            self.type = type
            self.hostname = hostname
            self.value = value
            self.ttl = ttl
            self.priority = priority
            self.weight = weight
            self.port = port
            self.flag = flag
            self.tag = tag
        }
    }
}
