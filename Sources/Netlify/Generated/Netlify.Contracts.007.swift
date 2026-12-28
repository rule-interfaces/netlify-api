public import Netlify_Types

extension Netlify.Path {
    public struct Deploys: Sendable {
        package let contract: NetlifyContracts.API
    }
}

extension Netlify.Path {
    public var deploys: Netlify.Path.Deploys { .init(contract: contract) }
}
