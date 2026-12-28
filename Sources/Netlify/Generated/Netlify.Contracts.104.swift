public import Netlify_Types

extension Netlify.Path.Deploy {
    public struct EdgeFunctions: Sendable {
        package let contract: NetlifyContracts.API
        package let deployId: String
    }
}

extension Netlify.Path.Deploy {
    public var edgeFunctions: Netlify.Path.Deploy.EdgeFunctions { .init(contract: contract, deployId: deployId) }
}
