public import JSON
public import JSON_Macros

extension Netlify {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExcludedFunctionRoute: Hashable, Sendable, JSON.Coded {
        public var pattern: String?
        public var literal: String?
        public var expression: String?

        public init(pattern: String? = nil, literal: String? = nil, expression: String? = nil) {
            self.pattern = pattern
            self.literal = literal
            self.expression = expression
        }
    }
}
