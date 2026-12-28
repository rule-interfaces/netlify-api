import Netlify_Contracts_2
public import Netlify_Types

extension Netlify.Path.Form {
    public struct Submissions: Sendable {
        package let contract: NetlifyContracts.API
        package let formId: String
    }
}

extension Netlify.Path.Form {
    public var submissions: Netlify.Path.Form.Submissions { .init(contract: contract, formId: formId) }
}

extension Netlify.Path.Form.Submissions {
    public func list(page: Int32? = nil, perPage: Int32? = nil) async throws(Netlify.Failure) -> [Netlify.Submission] {
        try await self.contract.forms.submissions.list(formId: self.formId, NetlifyContracts2.Forms.Submissions.Request.ListQuery(page: page, perPage: perPage))
    }
}
