public import Netlify

extension Netlify.API {
    public enum Laws {}
}

extension Netlify.API.Laws {
    public static func reads(_ call: Netlify.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Netlify.API.router)
    }
}
