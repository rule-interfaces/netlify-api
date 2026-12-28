public import Netlify_Types

extension Netlify.Path {
    public struct Builds: Sendable {
        package let contract: NetlifyContracts.API
    }
}

extension Netlify.Path {
    public var builds: Netlify.Path.Builds { .init(contract: contract) }
}
