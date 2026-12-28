public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Netlify {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceInstance: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var url: String?
        public var config: JSON?
        public var externalAttributes: JSON?
        public var serviceSlug: String?
        public var servicePath: String?
        public var serviceName: String?
        public var env: JSON?
        public var snippets: [JSON]?
        public var authUrl: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: String? = nil,
            url: String? = nil,
            config: JSON? = nil,
            externalAttributes: JSON? = nil,
            serviceSlug: String? = nil,
            servicePath: String? = nil,
            serviceName: String? = nil,
            env: JSON? = nil,
            snippets: [JSON]? = nil,
            authUrl: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.url = url
            self.config = config
            self.externalAttributes = externalAttributes
            self.serviceSlug = serviceSlug
            self.servicePath = servicePath
            self.serviceName = serviceName
            self.env = env
            self.snippets = snippets
            self.authUrl = authUrl
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}
