import Netlify_Contracts_2
public import Netlify_Types

extension Netlify.Path {
    public struct DnsZones: Sendable {
        package let contract: NetlifyContracts.API
    }
}

extension Netlify.Path {
    public var dnsZones: Netlify.Path.DnsZones { .init(contract: contract) }
}

extension Netlify.Path.DnsZones {
    public func list(accountSlug: String? = nil) async throws(Netlify.Failure) -> [Netlify.DnsZone] {
        try await self.contract.dnsZones.list(NetlifyContracts2.DnsZones.Request.ListQuery(accountSlug: accountSlug))
    }

    public func create(accountSlug: String? = nil, siteId: String? = nil, name: String? = nil) async throws(Netlify.Failure) -> Netlify.DnsZone {
        try await self.contract.dnsZones.create(NetlifyContracts2.DnsZones.Request.Create(accountSlug: accountSlug, siteId: siteId, name: name))
    }
}
