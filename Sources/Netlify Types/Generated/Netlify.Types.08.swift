public import JSON
public import JSON_Macros

extension Netlify {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AssetSignature: Hashable, Sendable, JSON.Coded {
        public var form: Netlify.AssetForm?
        public var asset: Netlify.Asset?

        public init(form: Netlify.AssetForm? = nil, asset: Netlify.Asset? = nil) {
            self.form = form
            self.asset = asset
        }
    }
}
