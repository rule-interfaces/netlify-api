public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Netlify_Types

extension NetlifyContracts2.Deploys {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ValidationsReport: ValidationsReport.Interface, Sendable {
        public protocol Interface {
            func update(deployId: String, _ request: NetlifyContracts2.Deploys.ValidationsReport.Request.Update) async throws(Netlify.Failure) -> Netlify.DeployValidationsReport
        }
    }
}

extension NetlifyContracts2.Deploys.ValidationsReport: HTTP.Interface {}

extension NetlifyContracts2.Deploys.ValidationsReport.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/deploys"
        \.deployId
        "validations_report"
        HTTP.Body.json(NetlifyContracts2.Deploys.ValidationsReport.Request.Update.self)
    }
}

extension NetlifyContracts2.Deploys.ValidationsReport {
    public enum Request {}
}

extension NetlifyContracts2.Deploys.ValidationsReport.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var secretsScan: JSON?

        public init(secretsScan: JSON? = nil) {
            self.secretsScan = secretsScan
        }
    }
}
