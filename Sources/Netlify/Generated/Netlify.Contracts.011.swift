import Netlify_Contracts_2
public import Netlify_Types

extension Netlify.Path.Hooks {
    public struct Types: Sendable {
        package let contract: NetlifyContracts.API
    }
}

extension Netlify.Path.Hooks {
    public var types: Netlify.Path.Hooks.Types { .init(contract: contract) }
}

extension Netlify.Path.Hooks.Types {
    public func list(siteId: String? = nil) async throws(Netlify.Failure) -> [Netlify.HookType] {
        try await self.contract.hooks.types.list(NetlifyContracts2.Hooks.Types.Request.ListQuery(siteId: siteId))
    }
}
