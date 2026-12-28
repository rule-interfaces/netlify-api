public import Netlify_Types

extension Netlify.Path {
    public struct Oauth: Sendable {
        package let contract: NetlifyContracts.API
    }
}

extension Netlify.Path {
    public var oauth: Netlify.Path.Oauth { .init(contract: contract) }
}
