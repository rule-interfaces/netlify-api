import Coder_Macros
public import JSON
public import JSON_Macros

extension Netlify.Failure {
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Explanation: JSON.Coded, Hashable, Sendable {
        public var code: Int64?
        public var message: String?
        public var errorCode: String?

        public init(code: Int64? = nil, message: String? = nil, errorCode: String? = nil) {
            self.code = code
            self.message = message
            self.errorCode = errorCode
        }
    }
}
