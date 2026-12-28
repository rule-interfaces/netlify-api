public import Netlify_Types

extension Netlify.Path.TeamId {
    public struct Builds: Sendable {
        package let contract: NetlifyContracts.API
        package let accountId: String
    }
}

extension Netlify.Path.TeamId {
    public var builds: Netlify.Path.TeamId.Builds { .init(contract: contract, accountId: accountId) }
}
