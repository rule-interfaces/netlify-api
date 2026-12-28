public import Netlify_Types

extension Netlify {
    public struct Path: Sendable {
        package let contract: NetlifyContracts.API

        public init(_ api: NetlifyContracts.API) { contract = api }
    }
}
