public import Netlify_Contracts_2
public import Netlify_Types

extension Netlify.Path {
    public struct Hooks: Sendable {
        package let contract: NetlifyContracts.API
    }
}

extension Netlify.Path {
    public var hooks: Netlify.Path.Hooks { .init(contract: contract) }
}

extension Netlify.Path.Hooks {
    public func list(siteId: String, formId: String? = nil, event: String? = nil) async throws(Netlify.Failure) -> [Netlify.Hook] {
        try await self.contract.hooks.list(NetlifyContracts2.Hooks.Request.ListQuery(siteId: siteId, formId: formId, event: event))
    }

    public func create(_ query: NetlifyContracts2.Hooks.Request.CreateQuery, _ request: NetlifyContracts2.Hooks.Request.Create) async throws(Netlify.Failure) -> Netlify.Hook {
        try await self.contract.hooks.create(query, request)
    }
}
