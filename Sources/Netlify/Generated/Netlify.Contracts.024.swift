public import Netlify_Types

extension Netlify.Path {
    public struct AiGateway: Sendable {
        package let contract: NetlifyContracts.API
    }
}

extension Netlify.Path {
    public var aiGateway: Netlify.Path.AiGateway { .init(contract: contract) }
}
