import Netlify_Contracts_1
public import Netlify_Types

extension Netlify.Path.Site.Database {
    public struct Branches: Sendable {
        package let contract: NetlifyContracts.API
        package let siteId: String
    }
}

extension Netlify.Path.Site.Database {
    public var branches: Netlify.Path.Site.Database.Branches { .init(contract: contract, siteId: siteId) }
}

extension Netlify.Path.Site.Database.Branches {
    public func get() async throws(Netlify.Failure) -> Netlify.DatabaseBranchesResponse { try await self.contract.sites.database.branches.get(siteId: self.siteId) }
}
