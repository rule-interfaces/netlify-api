public import JSON
public import JSON_Macros

extension Netlify {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FunctionRoute: Hashable, Sendable, JSON.Coded {
        public var pattern: String?
        public var literal: String?
        public var expression: String?
        public var methods: [Netlify.FunctionRoute.Methods]?
        public var preferStatic: Bool?

        public init(pattern: String? = nil, literal: String? = nil, expression: String? = nil, methods: [Netlify.FunctionRoute.Methods]? = nil, preferStatic: Bool? = nil) {
            self.pattern = pattern
            self.literal = literal
            self.expression = expression
            self.methods = methods
            self.preferStatic = preferStatic
        }
    }
}

extension Netlify.FunctionRoute.Methods {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GET": .get
            case "POST": .post
            case "PUT": .put
            case "PATCH": .patch
            case "DELETE": .delete
            case "OPTIONS": .options
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .get: "GET"
        case .post: "POST"
        case .put: "PUT"
        case .patch: "PATCH"
        case .delete: "DELETE"
        case .options: "OPTIONS"
        case .other(let value): value
        }
    }
}

extension Netlify.FunctionRoute {
    public enum Methods: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case get
        case post
        case put
        case patch
        case delete
        case options
        case other(String)
    }
}
