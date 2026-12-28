public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Netlify {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentRunner: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var siteId: String?
        public var parentAgentRunnerId: String?
        public var state: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var doneAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var title: String?
        public var branch: String?
        public var resultBranch: String?
        public var prUrl: String?
        public var prBranch: String?
        public var prState: String?
        public var prNumber: Int64?
        public var prIsBeingCreated: Bool?
        public var prError: String?
        public var currentTask: String?
        public var resultDiff: String?
        public var sha: String?
        public var mergeCommitSha: String?
        public var mergeCommitError: String?
        public var mergeCommitIsBeingCreated: Bool?
        public var baseDeployId: String?
        public var attachedFileKeys: [String]?
        public var activeSessionCreatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var hasResultDiff: Bool?
        public var latestSessionDeployId: String?
        public var latestSessionDeployUrl: String?
        public var previewState: String?
        public var user: Netlify.AgentRunnerUser?

        public init(
            id: String? = nil,
            siteId: String? = nil,
            parentAgentRunnerId: String? = nil,
            state: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            doneAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            title: String? = nil,
            branch: String? = nil,
            resultBranch: String? = nil,
            prUrl: String? = nil,
            prBranch: String? = nil,
            prState: String? = nil,
            prNumber: Int64? = nil,
            prIsBeingCreated: Bool? = nil,
            prError: String? = nil,
            currentTask: String? = nil,
            resultDiff: String? = nil,
            sha: String? = nil,
            mergeCommitSha: String? = nil,
            mergeCommitError: String? = nil,
            mergeCommitIsBeingCreated: Bool? = nil,
            baseDeployId: String? = nil,
            attachedFileKeys: [String]? = nil,
            activeSessionCreatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            hasResultDiff: Bool? = nil,
            latestSessionDeployId: String? = nil,
            latestSessionDeployUrl: String? = nil,
            previewState: String? = nil,
            user: Netlify.AgentRunnerUser? = nil
        ) {
            self.id = id
            self.siteId = siteId
            self.parentAgentRunnerId = parentAgentRunnerId
            self.state = state
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.doneAt = doneAt
            self.title = title
            self.branch = branch
            self.resultBranch = resultBranch
            self.prUrl = prUrl
            self.prBranch = prBranch
            self.prState = prState
            self.prNumber = prNumber
            self.prIsBeingCreated = prIsBeingCreated
            self.prError = prError
            self.currentTask = currentTask
            self.resultDiff = resultDiff
            self.sha = sha
            self.mergeCommitSha = mergeCommitSha
            self.mergeCommitError = mergeCommitError
            self.mergeCommitIsBeingCreated = mergeCommitIsBeingCreated
            self.baseDeployId = baseDeployId
            self.attachedFileKeys = attachedFileKeys
            self.activeSessionCreatedAt = activeSessionCreatedAt
            self.hasResultDiff = hasResultDiff
            self.latestSessionDeployId = latestSessionDeployId
            self.latestSessionDeployUrl = latestSessionDeployUrl
            self.previewState = previewState
            self.user = user
        }
    }
}
