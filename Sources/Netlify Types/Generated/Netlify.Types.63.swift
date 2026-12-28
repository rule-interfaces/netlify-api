public import JSON
public import JSON_Macros

extension Netlify {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AssetForm: Hashable, Sendable, JSON.Coded {
        public var url: String?
        public var fields: [String: String]?

        public init(url: String? = nil, fields: [String: String]? = nil) {
            self.url = url
            self.fields = fields
        }
    }
}
