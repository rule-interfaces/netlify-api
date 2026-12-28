import Netlify_Contracts_2
public import Netlify_Types

extension Netlify.Path.DnsZone {
    public struct DnsRecord: Sendable {
        package let contract: NetlifyContracts.API
        package let zoneId: String
        package let dnsRecordId: String
    }
}

extension Netlify.Path.DnsZone {
    public func dnsRecord(_ dnsRecordId: String) -> Netlify.Path.DnsZone.DnsRecord { .init(contract: contract, zoneId: zoneId, dnsRecordId: dnsRecordId) }
}

extension Netlify.Path.DnsZone.DnsRecord {
    public func get() async throws(Netlify.Failure) -> Netlify.DnsRecord { try await self.contract.dnsZones.dnsRecords.get(zoneId: self.zoneId, dnsRecordId: self.dnsRecordId) }

    public func delete() async throws(Netlify.Failure) { try await self.contract.dnsZones.dnsRecords.delete(zoneId: self.zoneId, dnsRecordId: self.dnsRecordId) }
}
