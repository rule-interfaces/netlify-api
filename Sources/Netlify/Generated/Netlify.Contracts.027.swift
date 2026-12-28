import Netlify_Contracts_1
public import Netlify_Types

extension Netlify.Path.Site {
    public struct Ssl: Sendable {
        package let contract: NetlifyContracts.API
        package let siteId: String
    }
}

extension Netlify.Path.Site {
    public var ssl: Netlify.Path.Site.Ssl { .init(contract: contract, siteId: siteId) }
}

extension Netlify.Path.Site.Ssl {
    public func get() async throws(Netlify.Failure) -> Netlify.SniCertificate { try await self.contract.sites.ssl.get(siteId: self.siteId) }

    public func create(certificate: String? = nil, key: String? = nil, caCertificates: String? = nil) async throws(Netlify.Failure) -> Netlify.SniCertificate {
        try await self.contract.sites.ssl.create(siteId: self.siteId, NetlifyContracts1.Sites.Ssl.Request.CreateQuery(certificate: certificate, key: key, caCertificates: caCertificates))
    }
}
