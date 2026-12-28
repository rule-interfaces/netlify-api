public import JSON
public import JSON_Macros

extension Netlify {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeployValidationsReport: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var deployId: String?
        public var secretScanResult: Netlify.DeployValidationsReportSecretScanResult?

        public init(id: String? = nil, deployId: String? = nil, secretScanResult: Netlify.DeployValidationsReportSecretScanResult? = nil) {
            self.id = id
            self.deployId = deployId
            self.secretScanResult = secretScanResult
        }
    }
}
