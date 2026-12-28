public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Netlify_Types

extension NetlifyContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Accounts: Accounts.Interface, Sendable {
        public protocol Interface {
            var env: NetlifyContracts2.Accounts.Env { get }
            var types: NetlifyContracts2.Accounts.Types { get }
            var audit: NetlifyContracts2.Accounts.Audit { get }
            var aiGateway: NetlifyContracts2.Accounts.AiGateway { get }
            func list(_ query: NetlifyContracts2.Accounts.Request.ListQuery) async throws(Netlify.Failure) -> [Netlify.AccountMembership]
            func create(_ request: NetlifyContracts2.Accounts.Request.Create) async throws(Netlify.Failure) -> Netlify.AccountMembership
            func get(accountId: String) async throws(Netlify.Failure) -> Netlify.AccountMembership
            func update(accountId: String, _ request: NetlifyContracts2.Accounts.Request.Update) async throws(Netlify.Failure) -> Netlify.AccountMembership
            func delete(accountId: String) async throws(Netlify.Failure)
        }
    }
}

extension NetlifyContracts2.Accounts: HTTP.Interface {}

extension NetlifyContracts2.Accounts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/accounts"
        HTTP.Query.form(NetlifyContracts2.Accounts.Request.ListQuery.self)
    }
}

extension NetlifyContracts2.Accounts.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/accounts"
        HTTP.Body.json(NetlifyContracts2.Accounts.Request.Create.self)
    }
}

extension NetlifyContracts2.Accounts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("api/v1/accounts/types")
        "api/v1/accounts"
        \.accountId
    }
}

extension NetlifyContracts2.Accounts.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/accounts"
        \.accountId
        HTTP.Body.json(NetlifyContracts2.Accounts.Request.Update.self)
    }
}

extension NetlifyContracts2.Accounts.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/accounts"
        \.accountId
    }
}

extension NetlifyContracts2.Accounts {
    public enum Request {}
}

extension NetlifyContracts2.Accounts.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form::Form.Coded {
        public var minimal: Bool?

        public init(minimal: Bool? = nil) {
            self.minimal = minimal
        }
    }
}

extension NetlifyContracts2.Accounts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var typeId: String
        public var paymentMethodId: String?
        public var period: NetlifyContracts2.Accounts.Request.Create.Period?
        public var extraSeatsBlock: Int64?

        public init(name: String, typeId: String, paymentMethodId: String? = nil, period: NetlifyContracts2.Accounts.Request.Create.Period? = nil, extraSeatsBlock: Int64? = nil) {
            self.name = name
            self.typeId = typeId
            self.paymentMethodId = paymentMethodId
            self.period = period
            self.extraSeatsBlock = extraSeatsBlock
        }
    }
}

extension NetlifyContracts2.Accounts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var slug: String?
        public var typeId: String?
        public var extraSeatsBlock: Int64?
        public var billingName: String?
        public var billingEmail: String?
        public var billingDetails: String?

        public init(
            name: String? = nil,
            slug: String? = nil,
            typeId: String? = nil,
            extraSeatsBlock: Int64? = nil,
            billingName: String? = nil,
            billingEmail: String? = nil,
            billingDetails: String? = nil
        ) {
            self.name = name
            self.slug = slug
            self.typeId = typeId
            self.extraSeatsBlock = extraSeatsBlock
            self.billingName = billingName
            self.billingEmail = billingEmail
            self.billingDetails = billingDetails
        }
    }
}

extension NetlifyContracts2.Accounts.Request.Create.Period {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "monthly": .monthly
            case "yearly": .yearly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .monthly: "monthly"
        case .yearly: "yearly"
        case .other(let value): value
        }
    }
}

extension NetlifyContracts2.Accounts.Request.Create {
    public enum Period: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case monthly
        case yearly
        case other(String)
    }
}
