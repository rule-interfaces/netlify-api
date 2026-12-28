public import JSON
public import JSON_Macros

extension Netlify {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RepoInfo: Hashable, Sendable, JSON.Coded {
        public var id: Int64?
        public var provider: String?
        public var deployKeyId: String?
        public var repoPath: String?
        public var repoBranch: String?
        public var dir: String?
        public var functionsDir: String?
        public var cmd: String?
        public var allowedBranches: [String]?
        public var publicRepo: Bool?
        public var privateLogs: Bool?
        public var repoUrl: String?
        public var env: [String: String]?
        public var installationId: Int64?
        public var stopBuilds: Bool?

        public init(
            id: Int64? = nil,
            provider: String? = nil,
            deployKeyId: String? = nil,
            repoPath: String? = nil,
            repoBranch: String? = nil,
            dir: String? = nil,
            functionsDir: String? = nil,
            cmd: String? = nil,
            allowedBranches: [String]? = nil,
            publicRepo: Bool? = nil,
            privateLogs: Bool? = nil,
            repoUrl: String? = nil,
            env: [String: String]? = nil,
            installationId: Int64? = nil,
            stopBuilds: Bool? = nil
        ) {
            self.id = id
            self.provider = provider
            self.deployKeyId = deployKeyId
            self.repoPath = repoPath
            self.repoBranch = repoBranch
            self.dir = dir
            self.functionsDir = functionsDir
            self.cmd = cmd
            self.allowedBranches = allowedBranches
            self.publicRepo = publicRepo
            self.privateLogs = privateLogs
            self.repoUrl = repoUrl
            self.env = env
            self.installationId = installationId
            self.stopBuilds = stopBuilds
        }
    }
}
