public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Netlify {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DevServerHook: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var title: String?
        public var branch: String?
        public var url: String?
        public var siteId: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var type: Netlify.DevServerHook.TypeValue?

        public init(
            id: String? = nil,
            title: String? = nil,
            branch: String? = nil,
            url: String? = nil,
            siteId: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            type: Netlify.DevServerHook.TypeValue? = nil
        ) {
            self.id = id
            self.title = title
            self.branch = branch
            self.url = url
            self.siteId = siteId
            self.createdAt = createdAt
            self.type = type
        }
    }
}

extension Netlify.DevServerHook.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "new_dev_server": .newDevServer
            case "content_refresh": .contentRefresh
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .newDevServer: "new_dev_server"
        case .contentRefresh: "content_refresh"
        case .other(let value): value
        }
    }
}

extension Netlify.DevServerHook {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case newDevServer
        case contentRefresh
        case other(String)
    }
}
