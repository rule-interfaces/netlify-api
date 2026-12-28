public import Coder
public import IETF_RFC_3339
public import JSON
import Netlify_Contracts_2
public import Netlify_Types

extension Netlify.Path {
    public struct Hook: Sendable {
        package let contract: NetlifyContracts.API
        package let hookId: String
    }
}

extension Netlify.Path {
    public func hook(_ hookId: String) -> Netlify.Path.Hook { .init(contract: contract, hookId: hookId) }
}

extension Netlify.Path.Hook {
    public func get() async throws(Netlify.Failure) -> Netlify.Hook { try await self.contract.hooks.get(hookId: self.hookId) }

    public func update(
        id: String? = nil,
        siteId: String? = nil,
        type: String? = nil,
        event: String? = nil,
        data: JSON? = nil,
        createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        disabled: Bool? = nil
    ) async throws(Netlify.Failure) -> Netlify.Hook {
        try await self.contract.hooks.update(
            hookId: self.hookId,
            NetlifyContracts2.Hooks.Request.Update(id: id, siteId: siteId, type: type, event: event, data: data, createdAt: createdAt, updatedAt: updatedAt, disabled: disabled)
        )
    }

    public func delete() async throws(Netlify.Failure) { try await self.contract.hooks.delete(hookId: self.hookId) }

    public func enable() async throws(Netlify.Failure) -> Netlify.Hook { try await self.contract.hooks.enable(hookId: self.hookId) }
}
