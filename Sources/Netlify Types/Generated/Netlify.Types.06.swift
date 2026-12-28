public import JSON
public import JSON_Macros

extension Netlify {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AssetPublicSignature: Hashable, Sendable, JSON.Coded {
        public var url: String?

        public init(url: String? = nil) {
            self.url = url
        }
    }
}
