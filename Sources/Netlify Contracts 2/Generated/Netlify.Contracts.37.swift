public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Netlify_Types

extension NetlifyContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DnsZones: DnsZones.Interface, Sendable {
        public protocol Interface {
            var transfer: NetlifyContracts2.DnsZones.Transfer { get }
            var dnsRecords: NetlifyContracts2.DnsZones.DnsRecords { get }
            func list(_ query: NetlifyContracts2.DnsZones.Request.ListQuery) async throws(Netlify.Failure) -> [Netlify.DnsZone]
            func create(_ request: NetlifyContracts2.DnsZones.Request.Create) async throws(Netlify.Failure) -> Netlify.DnsZone
            func get(zoneId: String) async throws(Netlify.Failure) -> Netlify.DnsZone
            func delete(zoneId: String) async throws(Netlify.Failure)
        }
    }
}

extension NetlifyContracts2.DnsZones: HTTP.Interface {}

extension NetlifyContracts2.DnsZones.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/dns_zones"
        HTTP.Query.form(NetlifyContracts2.DnsZones.Request.ListQuery.self)
    }
}

extension NetlifyContracts2.DnsZones.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/dns_zones"
        HTTP.Body.json(NetlifyContracts2.DnsZones.Request.Create.self)
    }
}

extension NetlifyContracts2.DnsZones.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/dns_zones"
        \.zoneId
    }
}

extension NetlifyContracts2.DnsZones.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/dns_zones"
        \.zoneId
    }
}

extension NetlifyContracts2.DnsZones {
    public enum Request {}
}

extension NetlifyContracts2.DnsZones.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var accountSlug: String?

        public init(accountSlug: String? = nil) {
            self.accountSlug = accountSlug
        }
    }
}

extension NetlifyContracts2.DnsZones.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var accountSlug: String?
        public var siteId: String?
        public var name: String?

        public init(accountSlug: String? = nil, siteId: String? = nil, name: String? = nil) {
            self.accountSlug = accountSlug
            self.siteId = siteId
            self.name = name
        }
    }
}
