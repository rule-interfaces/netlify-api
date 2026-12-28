public import Netlify_Types

extension Netlify.Path {
    public struct Forms: Sendable {
        package let contract: NetlifyContracts.API
    }
}

extension Netlify.Path {
    public var forms: Netlify.Path.Forms { .init(contract: contract) }
}
