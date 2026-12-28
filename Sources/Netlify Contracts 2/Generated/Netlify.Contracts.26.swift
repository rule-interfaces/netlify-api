public import HTTP
public import HTTP_Router_Interface
public import Interface

extension NetlifyContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Billing: Billing.Interface, Sendable {
        public protocol Interface {
            var paymentMethods: NetlifyContracts2.Billing.PaymentMethods { get }
        }
    }
}

extension NetlifyContracts2.Billing: HTTP.Interface {}
