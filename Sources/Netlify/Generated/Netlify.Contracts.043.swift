import Netlify_Contracts_1
public import Netlify_Types

extension Netlify.Path.Site {
    public struct Dns: Sendable {
        package let contract: NetlifyContracts.API
        package let siteId: String
    }
}

extension Netlify.Path.Site {
    public var dns: Netlify.Path.Site.Dns { .init(contract: contract, siteId: siteId) }
}

extension Netlify.Path.Site.Dns {
    public func list() async throws(Netlify.Failure) -> [Netlify.DnsZone] { try await self.contract.sites.dns.list(siteId: self.siteId) }

    public func configure() async throws(Netlify.Failure) -> [Netlify.DnsZone] { try await self.contract.sites.dns.configure(siteId: self.siteId) }
}
