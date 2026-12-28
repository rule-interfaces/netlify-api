import Netlify_Contracts_1
public import Netlify_Types

extension Netlify.Path.Site.Ssl {
    public struct Certificates: Sendable {
        package let contract: NetlifyContracts.API
        package let siteId: String
    }
}

extension Netlify.Path.Site.Ssl {
    public var certificates: Netlify.Path.Site.Ssl.Certificates { .init(contract: contract, siteId: siteId) }
}

extension Netlify.Path.Site.Ssl.Certificates {
    public func list(domain: String) async throws(Netlify.Failure) -> [Netlify.SniCertificate] {
        try await self.contract.sites.ssl.certificates.list(siteId: self.siteId, NetlifyContracts1.Sites.Ssl.Certificates.Request.ListQuery(domain: domain))
    }
}
