public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Netlify {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Service: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        public var slug: String?
        public var servicePath: String?
        public var longDescription: String?
        public var description: String?
        public var events: [JSON]?
        public var tags: [String]?
        public var icon: String?
        public var manifestUrl: String?
        public var environments: [String]?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: String? = nil,
            name: String? = nil,
            slug: String? = nil,
            servicePath: String? = nil,
            longDescription: String? = nil,
            description: String? = nil,
            events: [JSON]? = nil,
            tags: [String]? = nil,
            icon: String? = nil,
            manifestUrl: String? = nil,
            environments: [String]? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.name = name
            self.slug = slug
            self.servicePath = servicePath
            self.longDescription = longDescription
            self.description = description
            self.events = events
            self.tags = tags
            self.icon = icon
            self.manifestUrl = manifestUrl
            self.environments = environments
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}
