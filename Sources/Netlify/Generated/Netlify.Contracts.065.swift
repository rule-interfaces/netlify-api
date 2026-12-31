public import Netlify_Contracts_1

extension Netlify.Path.Site.Database {
    public struct BranchStep: Sendable {
        package let contract: NetlifyContracts.API
        package let siteId: String
        package let branchId: String
    }
}

extension Netlify.Path.Site.Database {
    public func branch(_ branchId: String) -> Netlify.Path.Site.Database.BranchStep { .init(contract: contract, siteId: siteId, branchId: branchId) }
}

extension Netlify.Path.Site.Database.BranchStep {
    public func get(role: NetlifyContracts1.Sites.Database.Branch.Request.GetQuery.Role? = nil) async throws(Netlify.Failure) -> Netlify.DatabaseBranchResponse {
        try await self.contract.sites.database.branch.get(siteId: self.siteId, branchId: self.branchId, NetlifyContracts1.Sites.Database.Branch.Request.GetQuery(role: role))
    }

    public func delete() async throws(Netlify.Failure) { try await self.contract.sites.database.branch.delete(siteId: self.siteId, branchId: self.branchId) }

    public func reset(
        force: Bool? = nil,
        role: NetlifyContracts1.Sites.Database.Branch.Request.ResetQuery.Role? = nil,
        sourceBranchId: String? = nil
    ) async throws(Netlify.Failure) -> Netlify.ResetDatabaseBranchResponse {
        try await self.contract.sites.database.branch.reset(
            siteId: self.siteId,
            branchId: self.branchId,
            NetlifyContracts1.Sites.Database.Branch.Request.ResetQuery(force: force, role: role),
            NetlifyContracts1.Sites.Database.Branch.Request.Reset(sourceBranchId: sourceBranchId)
        )
    }
}
