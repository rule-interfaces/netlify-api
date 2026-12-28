public import Netlify_Types

extension Netlify.Path {
    public struct Team: Sendable {
        package let contract: NetlifyContracts.API
        package let accountSlug: String
    }
}

extension Netlify.Path {
    public func team(_ accountSlug: String) -> Netlify.Path.Team { .init(contract: contract, accountSlug: accountSlug) }
}
