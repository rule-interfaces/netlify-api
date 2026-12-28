public import Netlify_Types

extension Netlify.Path {
    public struct Submissions: Sendable {
        package let contract: NetlifyContracts.API
    }
}

extension Netlify.Path {
    public var submissions: Netlify.Path.Submissions { .init(contract: contract) }
}
