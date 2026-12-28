public import JSON
public import JSON_Macros

extension Netlify {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountType: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        public var description: String?
        public var capabilities: JSON?
        public var monthlyDollarPrice: Int64?
        public var yearlyDollarPrice: Int64?
        public var monthlySeatsAddonDollarPrice: Int64?
        public var yearlySeatsAddonDollarPrice: Int64?

        public init(
            id: String? = nil,
            name: String? = nil,
            description: String? = nil,
            capabilities: JSON? = nil,
            monthlyDollarPrice: Int64? = nil,
            yearlyDollarPrice: Int64? = nil,
            monthlySeatsAddonDollarPrice: Int64? = nil,
            yearlySeatsAddonDollarPrice: Int64? = nil
        ) {
            self.id = id
            self.name = name
            self.description = description
            self.capabilities = capabilities
            self.monthlyDollarPrice = monthlyDollarPrice
            self.yearlyDollarPrice = yearlyDollarPrice
            self.monthlySeatsAddonDollarPrice = monthlySeatsAddonDollarPrice
            self.yearlySeatsAddonDollarPrice = yearlySeatsAddonDollarPrice
        }
    }
}
