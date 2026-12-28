public import Netlify_Types

extension Netlify.Path.Deploy {
    public struct Functions: Sendable {
        package let contract: NetlifyContracts.API
        package let deployId: String
    }
}

extension Netlify.Path.Deploy {
    public var functions: Netlify.Path.Deploy.Functions { .init(contract: contract, deployId: deployId) }
}
