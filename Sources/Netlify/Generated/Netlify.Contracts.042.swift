import Netlify_Contracts_1
public import Netlify_Types

extension Netlify.Path.Site {
    public struct Disable: Sendable {
        package let contract: NetlifyContracts.API
        package let siteId: String
    }
}

extension Netlify.Path.Site {
    public var disable: Netlify.Path.Site.Disable { .init(contract: contract, siteId: siteId) }
}

extension Netlify.Path.Site.Disable {
    public func run(reason: String) async throws(Netlify.Failure) { try await self.contract.sites.disable.run(siteId: self.siteId, NetlifyContracts1.Sites.Disable.Request.RunQuery(reason: reason)) }
}
