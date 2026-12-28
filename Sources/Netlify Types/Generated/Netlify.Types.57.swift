public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Netlify {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethod: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var methodName: String?
        public var type: String?
        public var state: String?
        public var data: Netlify.PaymentMethod.Data?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: String? = nil,
            methodName: String? = nil,
            type: String? = nil,
            state: String? = nil,
            data: Netlify.PaymentMethod.Data? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.methodName = methodName
            self.type = type
            self.state = state
            self.data = data
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}

extension Netlify.PaymentMethod {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var cardType: String?
        public var last4: String?
        public var email: String?

        public init(cardType: String? = nil, last4: String? = nil, email: String? = nil) {
            self.cardType = cardType
            self.last4 = last4
            self.email = email
        }
    }
}
