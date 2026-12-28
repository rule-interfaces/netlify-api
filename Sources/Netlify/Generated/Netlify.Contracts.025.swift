public import Netlify_Contracts_2
public import Netlify_Types

extension Netlify.Path.AiGateway {
    public struct Providers: Sendable {
        package let contract: NetlifyContracts.API
    }
}

extension Netlify.Path.AiGateway {
    public var providers: Netlify.Path.AiGateway.Providers { .init(contract: contract) }
}

extension Netlify.Path.AiGateway.Providers {
    public func get() async throws(Netlify.Failure) -> NetlifyContracts2.AiGateway.Providers.Reply.Get { try await self.contract.aiGateway.providers.get() }
}
