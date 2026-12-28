public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Netlify_Types

extension NetlifyContracts2.Billing {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PaymentMethods: PaymentMethods.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Netlify.Failure) -> [Netlify.PaymentMethod]
        }
    }
}

extension NetlifyContracts2.Billing.PaymentMethods: HTTP.Interface {}

extension NetlifyContracts2.Billing.PaymentMethods.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/billing/payment_methods"
    }
}
