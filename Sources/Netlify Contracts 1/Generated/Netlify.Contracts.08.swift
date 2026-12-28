public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Netlify_Types

extension NetlifyContracts1.Sites {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Assets: Assets.Interface, Sendable {
        public protocol Interface {
            var publicSignature: NetlifyContracts1.Sites.Assets.PublicSignature { get }
            func list(siteId: String) async throws(Netlify.Failure) -> [Netlify.Asset]
            func create(siteId: String, _ query: NetlifyContracts1.Sites.Assets.Request.CreateQuery) async throws(Netlify.Failure) -> Netlify.AssetSignature
            func get(siteId: String, assetId: String) async throws(Netlify.Failure) -> Netlify.Asset
            func update(siteId: String, assetId: String, _ query: NetlifyContracts1.Sites.Assets.Request.UpdateQuery) async throws(Netlify.Failure) -> Netlify.Asset
            func delete(siteId: String, assetId: String) async throws(Netlify.Failure)
        }
    }
}

extension NetlifyContracts1.Sites.Assets: HTTP.Interface {}

extension NetlifyContracts1.Sites.Assets.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/sites"
        \.siteId
        "assets"
    }
}

extension NetlifyContracts1.Sites.Assets.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/sites"
        \.siteId
        "assets"
        HTTP.Query.form(NetlifyContracts1.Sites.Assets.Request.CreateQuery.self)
    }
}

extension NetlifyContracts1.Sites.Assets.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/sites"
        \.siteId
        "assets"
        \.assetId
    }
}

extension NetlifyContracts1.Sites.Assets.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/sites"
        \.siteId
        "assets"
        \.assetId
        HTTP.Query.form(NetlifyContracts1.Sites.Assets.Request.UpdateQuery.self)
    }
}

extension NetlifyContracts1.Sites.Assets.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/sites"
        \.siteId
        "assets"
        \.assetId
    }
}

extension NetlifyContracts1.Sites.Assets {
    public enum Request {}
}

extension NetlifyContracts1.Sites.Assets.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form::Form.Coded {
        public var name: String
        public var size: Int64
        public var contentType: String
        public var visibility: String?

        public init(name: String, size: Int64, contentType: String, visibility: String? = nil) {
            self.name = name
            self.size = size
            self.contentType = contentType
            self.visibility = visibility
        }
    }
}

extension NetlifyContracts1.Sites.Assets.Request {
    @Form_Macros::Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form::Form.Coded {
        public var state: String

        public init(state: String) {
            self.state = state
        }
    }
}
