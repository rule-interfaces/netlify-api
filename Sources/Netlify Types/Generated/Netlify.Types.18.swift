public import JSON
public import JSON_Macros

extension Netlify {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeployedBranch: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var deployId: String?
        public var name: String?
        public var slug: String?
        public var url: String?
        public var sslUrl: String?

        public init(id: String? = nil, deployId: String? = nil, name: String? = nil, slug: String? = nil, url: String? = nil, sslUrl: String? = nil) {
            self.id = id
            self.deployId = deployId
            self.name = name
            self.slug = slug
            self.url = url
            self.sslUrl = sslUrl
        }
    }
}
