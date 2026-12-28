import Netlify_Contracts_2
public import Netlify_Types

extension Netlify.Path.TeamId.Builds {
    public struct Status: Sendable {
        package let contract: NetlifyContracts.API
        package let accountId: String
    }
}

extension Netlify.Path.TeamId.Builds {
    public var status: Netlify.Path.TeamId.Builds.Status { .init(contract: contract, accountId: accountId) }
}

extension Netlify.Path.TeamId.Builds.Status {
    public func list() async throws(Netlify.Failure) -> [Netlify.BuildStatus] { try await self.contract.builds.status.list(accountId: self.accountId) }
}
