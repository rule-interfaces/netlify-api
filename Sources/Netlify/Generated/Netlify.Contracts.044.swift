import Netlify_Contracts_1
public import Netlify_Types

extension Netlify.Path.Site {
    public struct Rollback: Sendable {
        package let contract: NetlifyContracts.API
        package let siteId: String
    }
}

extension Netlify.Path.Site {
    public var rollback: Netlify.Path.Site.Rollback { .init(contract: contract, siteId: siteId) }
}

extension Netlify.Path.Site.Rollback {
    public func run() async throws(Netlify.Failure) { try await self.contract.sites.rollback.run(siteId: self.siteId) }
}
