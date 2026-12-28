import Netlify_Contracts_2
public import Netlify_Types

extension Netlify.Path {
    public struct Submission: Sendable {
        package let contract: NetlifyContracts.API
        package let submissionId: String
    }
}

extension Netlify.Path {
    public func submission(_ submissionId: String) -> Netlify.Path.Submission { .init(contract: contract, submissionId: submissionId) }
}

extension Netlify.Path.Submission {
    public func list(query: String? = nil, page: Int32? = nil, perPage: Int32? = nil) async throws(Netlify.Failure) -> [Netlify.Submission] {
        try await self.contract.submissions.list(submissionId: self.submissionId, NetlifyContracts2.Submissions.Request.ListQuery(query: query, page: page, perPage: perPage))
    }

    public func delete() async throws(Netlify.Failure) { try await self.contract.submissions.delete(submissionId: self.submissionId) }
}
