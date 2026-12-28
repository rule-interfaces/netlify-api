import Netlify_Contracts_1
public import Netlify_Types

extension Netlify.Path.Site.AiGateway {
    public struct Token: Sendable {
        package let contract: NetlifyContracts.API
        package let siteId: String
    }
}

extension Netlify.Path.Site.AiGateway {
    public var token: Netlify.Path.Site.AiGateway.Token { .init(contract: contract, siteId: siteId) }
}

extension Netlify.Path.Site.AiGateway.Token {
    public func get() async throws(Netlify.Failure) -> Netlify.AiGatewayToken { try await self.contract.sites.aiGateway.token.get(siteId: self.siteId) }
}
