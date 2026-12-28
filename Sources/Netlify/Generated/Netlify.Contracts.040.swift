import Netlify_Contracts_1
public import Netlify_Types

extension Netlify.Path.Site {
    public struct UnlinkRepo: Sendable {
        package let contract: NetlifyContracts.API
        package let siteId: String
    }
}

extension Netlify.Path.Site {
    public var unlinkRepo: Netlify.Path.Site.UnlinkRepo { .init(contract: contract, siteId: siteId) }
}

extension Netlify.Path.Site.UnlinkRepo {
    public func run() async throws(Netlify.Failure) -> Netlify.Site { try await self.contract.sites.unlinkRepo.run(siteId: self.siteId) }
}
