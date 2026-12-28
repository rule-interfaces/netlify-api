public import Netlify_Types

extension Netlify.Path {
    public struct TeamId: Sendable {
        package let contract: NetlifyContracts.API
        package let accountId: String
    }
}

extension Netlify.Path {
    public func teamId(_ accountId: String) -> Netlify.Path.TeamId { .init(contract: contract, accountId: accountId) }
}
