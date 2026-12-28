public import JSON
import Netlify_Contracts_2
public import Netlify_Types

extension Netlify.Path.Deploy {
    public struct ValidationsReport: Sendable {
        package let contract: NetlifyContracts.API
        package let deployId: String
    }
}

extension Netlify.Path.Deploy {
    public var validationsReport: Netlify.Path.Deploy.ValidationsReport { .init(contract: contract, deployId: deployId) }
}

extension Netlify.Path.Deploy.ValidationsReport {
    public func update(secretsScan: JSON? = nil) async throws(Netlify.Failure) -> Netlify.DeployValidationsReport {
        try await self.contract.deploys.validationsReport.update(deployId: self.deployId, NetlifyContracts2.Deploys.ValidationsReport.Request.Update(secretsScan: secretsScan))
    }
}
