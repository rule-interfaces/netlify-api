public import Netlify_Types

extension Netlify.Path.TeamStep {
    public struct Builds: Sendable {
        package let contract: NetlifyContracts.API
        package let accountId: String
    }
}

extension Netlify.Path.TeamStep {
    public var builds: Netlify.Path.TeamStep.Builds { .init(contract: contract, accountId: accountId) }
}
