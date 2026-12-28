public import Coder
public import IETF_RFC_3339
public import JSON
public import Netlify_Contracts_1
public import Netlify_Types

extension Netlify.Path {
    public struct Site: Sendable {
        package let contract: NetlifyContracts.API
        package let siteId: String
    }
}

extension Netlify.Path {
    public func site(_ siteId: String) -> Netlify.Path.Site { .init(contract: contract, siteId: siteId) }
}

extension Netlify.Path.Site {
    public func get(featureFlags: String? = nil) async throws(Netlify.Failure) -> Netlify.Site {
        try await self.contract.sites.get(siteId: self.siteId, NetlifyContracts1.Sites.Request.GetQuery(featureFlags: featureFlags))
    }

    public func update(
        id: String? = nil,
        state: String? = nil,
        plan: String? = nil,
        name: String? = nil,
        customDomain: String? = nil,
        domainAliases: [String]? = nil,
        branchDeployCustomDomain: String? = nil,
        deployPreviewCustomDomain: String? = nil,
        password: String? = nil,
        notificationEmail: String? = nil,
        url: String? = nil,
        sslUrl: String? = nil,
        adminUrl: String? = nil,
        screenshotUrl: String? = nil,
        createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        userId: String? = nil,
        sessionId: String? = nil,
        ssl: Bool? = nil,
        forceSsl: Bool? = nil,
        managedDns: Bool? = nil,
        deployUrl: String? = nil,
        publishedDeploy: Netlify.Deploy? = nil,
        accountId: String? = nil,
        accountName: String? = nil,
        accountSlug: String? = nil,
        gitProvider: String? = nil,
        deployHook: String? = nil,
        capabilities: [String: JSON]? = nil,
        processingSettings: NetlifyContracts1.Sites.Request.Update.ProcessingSettings? = nil,
        buildSettings: Netlify.RepoInfo? = nil,
        idDomain: String? = nil,
        defaultHooksData: NetlifyContracts1.Sites.Request.Update.DefaultHooksData? = nil,
        buildImage: String? = nil,
        prerender: String? = nil,
        functionsRegion: String? = nil,
        preventNonGitProdDeploys: Bool? = nil,
        repo: Netlify.RepoInfo? = nil
    ) async throws(Netlify.Failure) -> Netlify.Site {
        try await self.contract.sites.update(
            siteId: self.siteId,
            NetlifyContracts1.Sites.Request.Update(
                id: id,
                state: state,
                plan: plan,
                name: name,
                customDomain: customDomain,
                domainAliases: domainAliases,
                branchDeployCustomDomain: branchDeployCustomDomain,
                deployPreviewCustomDomain: deployPreviewCustomDomain,
                password: password,
                notificationEmail: notificationEmail,
                url: url,
                sslUrl: sslUrl,
                adminUrl: adminUrl,
                screenshotUrl: screenshotUrl,
                createdAt: createdAt,
                updatedAt: updatedAt,
                userId: userId,
                sessionId: sessionId,
                ssl: ssl,
                forceSsl: forceSsl,
                managedDns: managedDns,
                deployUrl: deployUrl,
                publishedDeploy: publishedDeploy,
                accountId: accountId,
                accountName: accountName,
                accountSlug: accountSlug,
                gitProvider: gitProvider,
                deployHook: deployHook,
                capabilities: capabilities,
                processingSettings: processingSettings,
                buildSettings: buildSettings,
                idDomain: idDomain,
                defaultHooksData: defaultHooksData,
                buildImage: buildImage,
                prerender: prerender,
                functionsRegion: functionsRegion,
                preventNonGitProdDeploys: preventNonGitProdDeploys,
                repo: repo
            )
        )
    }

    public func delete() async throws(Netlify.Failure) { try await self.contract.sites.delete(siteId: self.siteId) }

    public func createAgentRunner(
        prompt: String,
        branch: String? = nil,
        deployId: String? = nil,
        agent: String? = nil,
        model: String? = nil,
        effort: NetlifyContracts1.Sites.Request.CreateAgentRunner.Effort? = nil,
        mode: NetlifyContracts1.Sites.Request.CreateAgentRunner.Mode? = nil
    ) async throws(Netlify.Failure) -> Netlify.AgentRunner {
        try await self.contract.sites.createAgentRunner(
            siteId: self.siteId,
            NetlifyContracts1.Sites.Request.CreateAgentRunner(prompt: prompt, branch: branch, deployId: deployId, agent: agent, model: model, effort: effort, mode: mode)
        )
    }
}
