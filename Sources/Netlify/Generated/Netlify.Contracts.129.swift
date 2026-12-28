public import Netlify_Types

extension Netlify.Path {
    public struct TeamStep: Sendable {
        package let contract: NetlifyContracts.API
        package let accountId: String
    }
}

extension Netlify.Path {
    public func team(_ accountId: String) -> Netlify.Path.TeamStep { .init(contract: contract, accountId: accountId) }
}
