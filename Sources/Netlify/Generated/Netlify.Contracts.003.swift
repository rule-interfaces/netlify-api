public import Coder
public import IETF_RFC_3339
public import JSON
public import Netlify_Contracts_1

extension Netlify.Path {
    public struct Sites: Sendable {
        package let contract: NetlifyContracts.API
    }
}

extension Netlify.Path {
    public var sites: Netlify.Path.Sites { .init(contract: contract) }
}

extension Netlify.Path.Sites {
    public func list(name: String? = nil, filter: NetlifyContracts1.Sites.Request.ListQuery.Filter? = nil, page: Int32? = nil, perPage: Int32? = nil) async throws(Netlify.Failure) -> [Netlify.Site] {
        try await self.contract.sites.list(NetlifyContracts1.Sites.Request.ListQuery(name: name, filter: filter, page: page, perPage: perPage))
    }

    public func create(
        configureDns: Bool? = nil,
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
        processingSettings: NetlifyContracts1.Sites.Request.Create.ProcessingSettings? = nil,
        buildSettings: Netlify.RepoInfo? = nil,
        idDomain: String? = nil,
        defaultHooksData: NetlifyContracts1.Sites.Request.Create.DefaultHooksData? = nil,
        buildImage: String? = nil,
        prerender: String? = nil,
        functionsRegion: String? = nil,
        preventNonGitProdDeploys: Bool? = nil,
        repo: Netlify.RepoInfo? = nil
    ) async throws(Netlify.Failure) -> Netlify.Site {
        try await self.contract.sites.create(
            NetlifyContracts1.Sites.Request.CreateQuery(configureDns: configureDns),
            NetlifyContracts1.Sites.Request.Create(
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
}
