import Netlify_Contracts_2
public import Netlify_Types

extension Netlify.Path.Billing {
    public struct PaymentMethods: Sendable {
        package let contract: NetlifyContracts.API
    }
}

extension Netlify.Path.Billing {
    public var paymentMethods: Netlify.Path.Billing.PaymentMethods { .init(contract: contract) }
}

extension Netlify.Path.Billing.PaymentMethods {
    public func list() async throws(Netlify.Failure) -> [Netlify.PaymentMethod] { try await self.contract.billing.paymentMethods.list() }
}
