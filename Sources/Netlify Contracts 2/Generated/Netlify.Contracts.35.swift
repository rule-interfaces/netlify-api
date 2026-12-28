public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Netlify_Types

extension NetlifyContracts2.DnsZones {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Transfer: Transfer.Interface, Sendable {
        public protocol Interface {
            func run(zoneId: String, _ query: NetlifyContracts2.DnsZones.Transfer.Request.RunQuery) async throws(Netlify.Failure) -> Netlify.DnsZone
        }
    }
}

extension NetlifyContracts2.DnsZones.Transfer: HTTP.Interface {}

extension NetlifyContracts2.DnsZones.Transfer.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/dns_zones"
        \.zoneId
        "transfer"
        HTTP.Query.form(NetlifyContracts2.DnsZones.Transfer.Request.RunQuery.self)
    }
}

extension NetlifyContracts2.DnsZones.Transfer {
    public enum Request {}
}

extension NetlifyContracts2.DnsZones.Transfer.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct RunQuery: Hashable, Sendable, Form::Form.Coded {
        public var accountId: String
        public var transferAccountId: String
        public var transferUserId: String

        public init(accountId: String, transferAccountId: String, transferUserId: String) {
            self.accountId = accountId
            self.transferAccountId = transferAccountId
            self.transferUserId = transferUserId
        }
    }
}
