import Netlify_Contracts_1
public import Netlify_Types

extension Netlify.Path.Site {
    public struct Form: Sendable {
        package let contract: NetlifyContracts.API
        package let siteId: String
        package let formId: String
    }
}

extension Netlify.Path.Site {
    public func form(_ formId: String) -> Netlify.Path.Site.Form { .init(contract: contract, siteId: siteId, formId: formId) }
}

extension Netlify.Path.Site.Form {
    public func delete() async throws(Netlify.Failure) { try await self.contract.sites.forms.delete(siteId: self.siteId, formId: self.formId) }
}
