import Netlify_Contracts_2
public import Netlify_Types

extension Netlify.Path {
    public struct DnsZone: Sendable {
        package let contract: NetlifyContracts.API
        package let zoneId: String
    }
}

extension Netlify.Path {
    public func dnsZone(_ zoneId: String) -> Netlify.Path.DnsZone { .init(contract: contract, zoneId: zoneId) }
}

extension Netlify.Path.DnsZone {
    public func get() async throws(Netlify.Failure) -> Netlify.DnsZone { try await self.contract.dnsZones.get(zoneId: self.zoneId) }

    public func delete() async throws(Netlify.Failure) { try await self.contract.dnsZones.delete(zoneId: self.zoneId) }
}
