import Coder_Macros
public import JSON
public import JSON_Macros

extension Netlify {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeployValidationsReportSecretScanResult: Hashable, Sendable, JSON.Coded {
        @Named("scannedFilesCount")
        public var scannedFilesCount: Int64?
        @Named("secretsScanMatches")
        public var secretsScanMatches: [String]?

        public init(scannedFilesCount: Int64? = nil, secretsScanMatches: [String]? = nil) {
            self.scannedFilesCount = scannedFilesCount
            self.secretsScanMatches = secretsScanMatches
        }
    }
}
