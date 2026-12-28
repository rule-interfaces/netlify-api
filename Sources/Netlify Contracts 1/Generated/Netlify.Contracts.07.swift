public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Netlify_Types

extension NetlifyContracts1.Sites.Assets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PublicSignature: PublicSignature.Interface, Sendable {
        public protocol Interface {
            func get(siteId: String, assetId: String) async throws(Netlify.Failure) -> Netlify.AssetPublicSignature
        }
    }
}

extension NetlifyContracts1.Sites.Assets.PublicSignature: HTTP.Interface {}

extension NetlifyContracts1.Sites.Assets.PublicSignature.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/sites"
        \.siteId
        "assets"
        \.assetId
        "public_signature"
    }
}
