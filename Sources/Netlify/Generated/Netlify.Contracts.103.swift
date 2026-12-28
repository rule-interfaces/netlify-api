public import Netlify_Types

extension Netlify.Path.Deploy {
    public struct Server: Sendable {
        package let contract: NetlifyContracts.API
        package let deployId: String
    }
}

extension Netlify.Path.Deploy {
    public var server: Netlify.Path.Deploy.Server { .init(contract: contract, deployId: deployId) }
}
