public import Netlify_Types

extension Netlify.Path {
    public struct Billing: Sendable {
        package let contract: NetlifyContracts.API
    }
}

extension Netlify.Path {
    public var billing: Netlify.Path.Billing { .init(contract: contract) }
}
