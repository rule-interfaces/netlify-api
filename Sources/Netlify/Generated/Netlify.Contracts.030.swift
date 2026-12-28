import Netlify_Contracts_1
public import Netlify_Types

extension Netlify.Path.Site {
    public struct Forms: Sendable {
        package let contract: NetlifyContracts.API
        package let siteId: String
    }
}

extension Netlify.Path.Site {
    public var forms: Netlify.Path.Site.Forms { .init(contract: contract, siteId: siteId) }
}

extension Netlify.Path.Site.Forms {
    public func list() async throws(Netlify.Failure) -> [Netlify.Form] { try await self.contract.sites.forms.list(siteId: self.siteId) }
}
