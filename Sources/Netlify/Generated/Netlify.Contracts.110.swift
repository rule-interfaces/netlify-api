public import Netlify_Types

extension Netlify.Path {
    public struct Form: Sendable {
        package let contract: NetlifyContracts.API
        package let formId: String
    }
}

extension Netlify.Path {
    public func form(_ formId: String) -> Netlify.Path.Form { .init(contract: contract, formId: formId) }
}
