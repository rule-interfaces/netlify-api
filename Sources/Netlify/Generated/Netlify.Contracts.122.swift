import Netlify_Contracts_2
public import Netlify_Types

extension Netlify.Path.DnsZone {
    public struct Transfer: Sendable {
        package let contract: NetlifyContracts.API
        package let zoneId: String
    }
}

extension Netlify.Path.DnsZone {
    public var transfer: Netlify.Path.DnsZone.Transfer { .init(contract: contract, zoneId: zoneId) }
}

extension Netlify.Path.DnsZone.Transfer {
    public func run(accountId: String, transferAccountId: String, transferUserId: String) async throws(Netlify.Failure) -> Netlify.DnsZone {
        try await self.contract.dnsZones.transfer.run(
            zoneId: self.zoneId,
            NetlifyContracts2.DnsZones.Transfer.Request.RunQuery(accountId: accountId, transferAccountId: transferAccountId, transferUserId: transferUserId)
        )
    }
}
