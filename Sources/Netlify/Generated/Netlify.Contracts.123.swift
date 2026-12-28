import Netlify_Contracts_2
public import Netlify_Types

extension Netlify.Path.DnsZone {
    public struct DnsRecords: Sendable {
        package let contract: NetlifyContracts.API
        package let zoneId: String
    }
}

extension Netlify.Path.DnsZone {
    public var dnsRecords: Netlify.Path.DnsZone.DnsRecords { .init(contract: contract, zoneId: zoneId) }
}

extension Netlify.Path.DnsZone.DnsRecords {
    public func list() async throws(Netlify.Failure) -> [Netlify.DnsRecord] { try await self.contract.dnsZones.dnsRecords.list(zoneId: self.zoneId) }

    public func create(
        type: String? = nil,
        hostname: String? = nil,
        value: String? = nil,
        ttl: Int64? = nil,
        priority: Int64? = nil,
        weight: Int64? = nil,
        port: Int64? = nil,
        flag: Int64? = nil,
        tag: String? = nil
    ) async throws(Netlify.Failure) -> Netlify.DnsRecord {
        try await self.contract.dnsZones.dnsRecords.create(
            zoneId: self.zoneId,
            NetlifyContracts2.DnsZones.DnsRecords.Request.Create(type: type, hostname: hostname, value: value, ttl: ttl, priority: priority, weight: weight, port: port, flag: flag, tag: tag)
        )
    }
}
