public import HTTP
public import HTTP_Router_Reply
public import JSON
import Netlify_Contracts_1
public import Netlify_Types

extension Netlify.Path.Site.Database {
    public struct Branch: Sendable {
        package let contract: NetlifyContracts.API
        package let siteId: String
    }
}

extension Netlify.Path.Site.Database {
    public var branch: Netlify.Path.Site.Database.Branch { .init(contract: contract, siteId: siteId) }
}

extension Netlify.Path.Site.Database.Branch {
    public func create(branchId: String, parentBranchId: String? = nil, metadata: JSON? = nil) async throws(Netlify.Failure) -> Netlify.DatabaseBranchResponse {
        try await self.contract.sites.database.branch.create(
            siteId: self.siteId,
            NetlifyContracts1.Sites.Database.Branch.Request.Create(branchId: branchId, parentBranchId: parentBranchId, metadata: metadata)
        ).body
    }

    public func createReply(
        branchId: String,
        parentBranchId: String? = nil,
        metadata: JSON? = nil
    ) async throws(Netlify.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Netlify.DatabaseBranchResponse> {
        try await self.contract.sites.database.branch.create(
            siteId: self.siteId,
            NetlifyContracts1.Sites.Database.Branch.Request.Create(branchId: branchId, parentBranchId: parentBranchId, metadata: metadata)
        )
    }
}
