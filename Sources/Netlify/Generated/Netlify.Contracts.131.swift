import Netlify_Contracts_2
public import Netlify_Types

extension Netlify.Path.TeamStep.Builds {
    public struct Status: Sendable {
        package let contract: NetlifyContracts.API
        package let accountId: String
    }
}

extension Netlify.Path.TeamStep.Builds {
    public var status: Netlify.Path.TeamStep.Builds.Status { .init(contract: contract, accountId: accountId) }
}

extension Netlify.Path.TeamStep.Builds.Status {
    public func list() async throws(Netlify.Failure) -> [Netlify.BuildStatus] { try await self.contract.builds.status.list(accountId: self.accountId) }
}
