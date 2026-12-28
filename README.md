# netlify-api

An unofficial interface for the Netlify API. Not affiliated with or endorsed by Netlify.

The whole Netlify API in Swift, written from Netlify's own description.

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/netlify-api", branch: "main")`
- `.product(name: "Netlify", package: "netlify-api")`
- `.product(name: "Netlify HTTP Client", package: "netlify-api")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Netlify Test Support", package: "netlify-api")`

Module `Async` here has the same name as the one of vapor/core; to use both, write:

`.product(name: "Async", package: "core", moduleAliases: ["Async": "VaporAsync"])`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `HTTP` here has the same name as the one of Zewo/zewo, and no alias is known to build both into one app.

Module `Path` here has the same name as the one of mxcl/path.swift; to use both, write:

`.product(name: "Path", package: "path.swift", moduleAliases: ["Path": "MXPath"])`

Module `Path` here has the same name as the one of mxcl/swift-sh, and no alias is known to build both into one app.

Module `Storage` here has the same name as the one of supabase/supabase-swift; to use both, write:

`.product(name: "Storage", package: "supabase-swift", moduleAliases: ["Storage": "SupabaseStorage"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `Netlify` (library)
- `Netlify HTTP Client` (library)
- `Netlify Test Support` (library)

## Traits

- `HTTPClient`
- `Generator`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Operations

### `NetlifyContracts1.Sites`

- `list(_:)`: `GET /api/v1/sites`
- `create(_:_:)`: `POST /api/v1/sites`
- `get(siteId:_:)`: `GET /api/v1/sites/{siteId}`
- `update(siteId:_:)`: `PATCH /api/v1/sites/{siteId}`
- `delete(siteId:)`: `DELETE /api/v1/sites/{siteId}`
- `list(accountSlug:_:)`: `GET /api/v1/{accountSlug}/sites`
- `createInTeam(accountSlug:_:_:)`: `POST /api/v1/{accountSlug}/sites`
- `createAgentRunner(siteId:_:)`: `POST /api/v1/sites/{siteId}/agent_runners`

### `NetlifyContracts1.Sites.AgentRunnerHooks`

- `list(siteId:)`: `GET /api/v1/sites/{siteId}/agent_runner_hooks`
- `create(siteId:_:)`: `POST /api/v1/sites/{siteId}/agent_runner_hooks`
- `get(siteId:id:)`: `GET /api/v1/sites/{siteId}/agent_runner_hooks/{id}`
- `update(siteId:id:_:)`: `PUT /api/v1/sites/{siteId}/agent_runner_hooks/{id}`
- `delete(siteId:id:)`: `DELETE /api/v1/sites/{siteId}/agent_runner_hooks/{id}`

### `NetlifyContracts1.Sites.AiGateway.Token`

- `get(siteId:)`: `GET /api/v1/sites/{siteId}/ai-gateway/token`

### `NetlifyContracts1.Sites.Assets`

- `list(siteId:)`: `GET /api/v1/sites/{siteId}/assets`
- `create(siteId:_:)`: `POST /api/v1/sites/{siteId}/assets`
- `get(siteId:assetId:)`: `GET /api/v1/sites/{siteId}/assets/{assetId}`
- `update(siteId:assetId:_:)`: `PUT /api/v1/sites/{siteId}/assets/{assetId}`
- `delete(siteId:assetId:)`: `DELETE /api/v1/sites/{siteId}/assets/{assetId}`

### `NetlifyContracts1.Sites.Assets.PublicSignature`

- `get(siteId:assetId:)`: `GET /api/v1/sites/{siteId}/assets/{assetId}/public_signature`

### `NetlifyContracts1.Sites.BuildHooks`

- `list(siteId:)`: `GET /api/v1/sites/{siteId}/build_hooks`
- `create(siteId:_:)`: `POST /api/v1/sites/{siteId}/build_hooks`
- `get(siteId:id:)`: `GET /api/v1/sites/{siteId}/build_hooks/{id}`
- `update(siteId:id:_:)`: `PUT /api/v1/sites/{siteId}/build_hooks/{id}`
- `delete(siteId:id:)`: `DELETE /api/v1/sites/{siteId}/build_hooks/{id}`

### `NetlifyContracts1.Sites.Builds`

- `list(siteId:_:)`: `GET /api/v1/sites/{siteId}/builds`
- `create(siteId:_:_:)`: `POST /api/v1/sites/{siteId}/builds`

### `NetlifyContracts1.Sites.Database`

- `get(siteId:_:)`: `GET /api/v1/sites/{siteId}/database`
- `create(siteId:_:)`: `POST /api/v1/sites/{siteId}/database`
- `delete(siteId:)`: `DELETE /api/v1/sites/{siteId}/database`

### `NetlifyContracts1.Sites.Database.Branch`

- `create(siteId:_:)`: `POST /api/v1/sites/{siteId}/database/branch`
- `get(siteId:branchId:_:)`: `GET /api/v1/sites/{siteId}/database/branch/{branchId}`
- `delete(siteId:branchId:)`: `DELETE /api/v1/sites/{siteId}/database/branch/{branchId}`
- `reset(siteId:branchId:_:_:)`: `POST /api/v1/sites/{siteId}/database/branch/{branchId}/reset`

### `NetlifyContracts1.Sites.Database.Branch.Compute.Settings`

- `replace(siteId:branchId:_:)`: `PUT /api/v1/sites/{siteId}/database/branch/{branchId}/compute/settings`

### `NetlifyContracts1.Sites.Database.Branches`

- `get(siteId:)`: `GET /api/v1/sites/{siteId}/database/branches`

### `NetlifyContracts1.Sites.Database.Compute.Settings`

- `get(siteId:)`: `GET /api/v1/sites/{siteId}/database/compute/settings`
- `replace(siteId:_:)`: `PUT /api/v1/sites/{siteId}/database/compute/settings`
- `delete(siteId:)`: `DELETE /api/v1/sites/{siteId}/database/compute/settings`

### `NetlifyContracts1.Sites.Database.Migrations`

- `get(siteId:_:)`: `GET /api/v1/sites/{siteId}/database/migrations`
- `get(siteId:name:_:)`: `GET /api/v1/sites/{siteId}/database/migrations/{name}`
- `run(siteId:deployId:_:)`: `POST /api/v1/sites/{siteId}/database/migrations/{deployId}`

### `NetlifyContracts1.Sites.Database.Snapshot`

- `create(siteId:_:)`: `POST /api/v1/sites/{siteId}/database/snapshot`
- `delete(siteId:snapshotId:)`: `DELETE /api/v1/sites/{siteId}/database/snapshot/{snapshotId}`
- `restore(siteId:snapshotId:_:)`: `POST /api/v1/sites/{siteId}/database/snapshot/{snapshotId}/restore`

### `NetlifyContracts1.Sites.Database.Snapshots`

- `get(siteId:)`: `GET /api/v1/sites/{siteId}/database/snapshots`

### `NetlifyContracts1.Sites.DeployedBranches`

- `list(siteId:)`: `GET /api/v1/sites/{siteId}/deployed-branches`

### `NetlifyContracts1.Sites.Deploys`

- `list(siteId:_:)`: `GET /api/v1/sites/{siteId}/deploys`
- `create(siteId:_:_:)`: `POST /api/v1/sites/{siteId}/deploys`
- `get(siteId:deployId:)`: `GET /api/v1/sites/{siteId}/deploys/{deployId}`
- `update(siteId:deployId:_:_:)`: `PUT /api/v1/sites/{siteId}/deploys/{deployId}`
- `delete(siteId:deployId:)`: `DELETE /api/v1/sites/{siteId}/deploys/{deployId}`
- `restore(siteId:deployId:)`: `POST /api/v1/sites/{siteId}/deploys/{deployId}/restore`
- `createZip(siteId:_:_:)`: `POST /api/v1/sites/{siteId}/deploys`

### `NetlifyContracts1.Sites.DevServerHooks`

- `list(siteId:)`: `GET /api/v1/sites/{siteId}/dev_server_hooks`
- `create(siteId:_:)`: `POST /api/v1/sites/{siteId}/dev_server_hooks`
- `get(siteId:id:)`: `GET /api/v1/sites/{siteId}/dev_server_hooks/{id}`
- `update(siteId:id:_:)`: `PUT /api/v1/sites/{siteId}/dev_server_hooks/{id}`
- `delete(siteId:id:)`: `DELETE /api/v1/sites/{siteId}/dev_server_hooks/{id}`

### `NetlifyContracts1.Sites.DevServers`

- `list(siteId:_:)`: `GET /api/v1/sites/{siteId}/dev_servers`
- `create(siteId:_:)`: `POST /api/v1/sites/{siteId}/dev_servers`
- `delete(siteId:_:)`: `DELETE /api/v1/sites/{siteId}/dev_servers`
- `get(siteId:devServerId:)`: `GET /api/v1/sites/{siteId}/dev_servers/{devServerId}`
- `activity(siteId:devServerId:)`: `POST /api/v1/sites/{siteId}/dev_servers/{devServerId}/activity`
- `state(siteId:devServerId:_:)`: `POST /api/v1/sites/{siteId}/dev_servers/{devServerId}/state`

### `NetlifyContracts1.Sites.Disable`

- `run(siteId:_:)`: `PUT /api/v1/sites/{siteId}/disable`

### `NetlifyContracts1.Sites.Dns`

- `list(siteId:)`: `GET /api/v1/sites/{siteId}/dns`
- `configure(siteId:)`: `PUT /api/v1/sites/{siteId}/dns`

### `NetlifyContracts1.Sites.Enable`

- `run(siteId:)`: `PUT /api/v1/sites/{siteId}/enable`

### `NetlifyContracts1.Sites.Env`

- `list(siteId:_:)`: `GET /api/v1/sites/{siteId}/env`

### `NetlifyContracts1.Sites.Files`

- `list(siteId:)`: `GET /api/v1/sites/{siteId}/files`
- `get(siteId:filePath:_:)`: `GET /api/v1/sites/{siteId}/files/{filePath}`

### `NetlifyContracts1.Sites.Forms`

- `list(siteId:)`: `GET /api/v1/sites/{siteId}/forms`
- `delete(siteId:formId:)`: `DELETE /api/v1/sites/{siteId}/forms/{formId}`

### `NetlifyContracts1.Sites.Functions`

- `list(siteId:_:)`: `GET /api/v1/sites/{siteId}/functions`

### `NetlifyContracts1.Sites.Identity.Users`

- `get(siteId:identityId:userId:)`: `GET /api/v1/sites/{siteId}/identity/{identityId}/users/{userId}`

### `NetlifyContracts1.Sites.Identity.Users.Lookup`

- `create(siteId:identityId:_:)`: `POST /api/v1/sites/{siteId}/identity/{identityId}/users/lookup`

### `NetlifyContracts1.Sites.Metadata`

- `get(siteId:)`: `GET /api/v1/sites/{siteId}/metadata`
- `update(siteId:_:)`: `PUT /api/v1/sites/{siteId}/metadata`

### `NetlifyContracts1.Sites.PluginRuns.Latest`

- `list(siteId:_:)`: `GET /api/v1/sites/{siteId}/plugin_runs/latest`

### `NetlifyContracts1.Sites.Plugins`

- `update(siteId:package:_:)`: `PUT /api/v1/sites/{siteId}/plugins/{package}`

### `NetlifyContracts1.Sites.Rollback`

- `run(siteId:)`: `PUT /api/v1/sites/{siteId}/rollback`

### `NetlifyContracts1.Sites.ServiceInstances`

- `list(siteId:)`: `GET /api/v1/sites/{siteId}/service-instances`

### `NetlifyContracts1.Sites.Services.Instances`

- `create(siteId:addon:_:)`: `POST /api/v1/sites/{siteId}/services/{addon}/instances`
- `get(siteId:addon:instanceId:)`: `GET /api/v1/sites/{siteId}/services/{addon}/instances/{instanceId}`
- `update(siteId:addon:instanceId:_:)`: `PUT /api/v1/sites/{siteId}/services/{addon}/instances/{instanceId}`
- `delete(siteId:addon:instanceId:)`: `DELETE /api/v1/sites/{siteId}/services/{addon}/instances/{instanceId}`

### `NetlifyContracts1.Sites.Snippets`

- `list(siteId:)`: `GET /api/v1/sites/{siteId}/snippets`
- `create(siteId:_:)`: `POST /api/v1/sites/{siteId}/snippets`
- `get(siteId:snippetId:)`: `GET /api/v1/sites/{siteId}/snippets/{snippetId}`
- `update(siteId:snippetId:_:)`: `PUT /api/v1/sites/{siteId}/snippets/{snippetId}`
- `delete(siteId:snippetId:)`: `DELETE /api/v1/sites/{siteId}/snippets/{snippetId}`

### `NetlifyContracts1.Sites.Ssl`

- `get(siteId:)`: `GET /api/v1/sites/{siteId}/ssl`
- `create(siteId:_:)`: `POST /api/v1/sites/{siteId}/ssl`

### `NetlifyContracts1.Sites.Ssl.Certificates`

- `list(siteId:_:)`: `GET /api/v1/sites/{siteId}/ssl/certificates`

### `NetlifyContracts1.Sites.Submissions`

- `list(siteId:_:)`: `GET /api/v1/sites/{siteId}/submissions`

### `NetlifyContracts1.Sites.TrafficSplits`

- `list(siteId:)`: `GET /api/v1/sites/{siteId}/traffic_splits`
- `create(siteId:_:)`: `POST /api/v1/sites/{siteId}/traffic_splits`
- `get(siteId:splitTestId:)`: `GET /api/v1/sites/{siteId}/traffic_splits/{splitTestId}`
- `update(siteId:splitTestId:_:)`: `PUT /api/v1/sites/{siteId}/traffic_splits/{splitTestId}`
- `publish(siteId:splitTestId:)`: `POST /api/v1/sites/{siteId}/traffic_splits/{splitTestId}/publish`
- `unpublish(siteId:splitTestId:)`: `POST /api/v1/sites/{siteId}/traffic_splits/{splitTestId}/unpublish`

### `NetlifyContracts1.Sites.UnlinkRepo`

- `run(siteId:)`: `PUT /api/v1/sites/{siteId}/unlink_repo`

### `NetlifyContracts2.Accounts`

- `list(_:)`: `GET /api/v1/accounts`
- `create(_:)`: `POST /api/v1/accounts`
- `get(accountId:)`: `GET /api/v1/accounts/{accountId}`
- `update(accountId:_:)`: `PUT /api/v1/accounts/{accountId}`
- `delete(accountId:)`: `DELETE /api/v1/accounts/{accountId}`

### `NetlifyContracts2.Accounts.AiGateway.Token`

- `get(accountId:)`: `GET /api/v1/accounts/{accountId}/ai-gateway/token`

### `NetlifyContracts2.Accounts.Audit`

- `list(accountId:_:)`: `GET /api/v1/accounts/{accountId}/audit`

### `NetlifyContracts2.Accounts.Env`

- `list(accountId:_:)`: `GET /api/v1/accounts/{accountId}/env`
- `create(accountId:_:_:)`: `POST /api/v1/accounts/{accountId}/env`
- `get(accountId:key:_:)`: `GET /api/v1/accounts/{accountId}/env/{key}`
- `replace(accountId:key:_:_:)`: `PUT /api/v1/accounts/{accountId}/env/{key}`
- `update(accountId:key:_:_:)`: `PATCH /api/v1/accounts/{accountId}/env/{key}`
- `delete(accountId:key:_:)`: `DELETE /api/v1/accounts/{accountId}/env/{key}`

### `NetlifyContracts2.Accounts.Env.Value`

- `delete(accountId:key:id:_:)`: `DELETE /api/v1/accounts/{accountId}/env/{key}/value/{id}`

### `NetlifyContracts2.Accounts.Types`

- `list()`: `GET /api/v1/accounts/types`

### `NetlifyContracts2.AgentRunners`

- `list(_:)`: `GET /api/v1/agent_runners`
- `create(_:)`: `POST /api/v1/agent_runners`
- `get(agentRunnerId:)`: `GET /api/v1/agent_runners/{agentRunnerId}`
- `update(agentRunnerId:)`: `PATCH /api/v1/agent_runners/{agentRunnerId}`
- `delete(agentRunnerId:)`: `DELETE /api/v1/agent_runners/{agentRunnerId}`
- `stop(agentRunnerId:)`: `POST /api/v1/agent_runners/{agentRunnerId}/stop`
- `archive(agentRunnerId:)`: `POST /api/v1/agent_runners/{agentRunnerId}/archive`
- `pullRequest(agentRunnerId:)`: `POST /api/v1/agent_runners/{agentRunnerId}/pull_request`
- `commit(agentRunnerId:_:)`: `POST /api/v1/agent_runners/{agentRunnerId}/commit`

### `NetlifyContracts2.AgentRunners.Diff`

- `get(agentRunnerId:_:)`: `GET /api/v1/agent_runners/{agentRunnerId}/diff`

### `NetlifyContracts2.AgentRunners.Sessions`

- `list(agentRunnerId:_:)`: `GET /api/v1/agent_runners/{agentRunnerId}/sessions`
- `create(agentRunnerId:_:_:)`: `POST /api/v1/agent_runners/{agentRunnerId}/sessions`
- `get(agentRunnerId:agentRunnerSessionId:)`: `GET /api/v1/agent_runners/{agentRunnerId}/sessions/{agentRunnerSessionId}`
- `update(agentRunnerId:agentRunnerSessionId:_:)`: `PATCH /api/v1/agent_runners/{agentRunnerId}/sessions/{agentRunnerSessionId}`
- `delete(agentRunnerId:agentRunnerSessionId:)`: `DELETE /api/v1/agent_runners/{agentRunnerId}/sessions/{agentRunnerSessionId}`
- `stop(agentRunnerId:agentRunnerSessionId:)`: `POST /api/v1/agent_runners/{agentRunnerId}/sessions/{agentRunnerSessionId}/stop`
- `answer(agentRunnerId:agentRunnerSessionId:_:)`: `POST /api/v1/agent_runners/{agentRunnerId}/sessions/{agentRunnerSessionId}/answers`

### `NetlifyContracts2.AgentRunners.UploadUrl`

- `create(_:)`: `POST /api/v1/agent_runners/upload_url`

### `NetlifyContracts2.AiGateway.Providers`

- `get()`: `GET /api/v1/ai-gateway/providers`

### `NetlifyContracts2.Billing.PaymentMethods`

- `list()`: `GET /api/v1/billing/payment_methods`

### `NetlifyContracts2.Builds`

- `get(buildId:)`: `GET /api/v1/builds/{buildId}`
- `log(buildId:_:)`: `POST /api/v1/builds/{buildId}/log`
- `start(buildId:_:)`: `POST /api/v1/builds/{buildId}/start`

### `NetlifyContracts2.Builds.Status`

- `list(accountId:)`: `GET /api/v1/{accountId}/builds/status`

### `NetlifyContracts2.DeployKeys`

- `list()`: `GET /api/v1/deploy_keys`
- `create()`: `POST /api/v1/deploy_keys`
- `get(keyId:)`: `GET /api/v1/deploy_keys/{keyId}`
- `delete(keyId:)`: `DELETE /api/v1/deploy_keys/{keyId}`

### `NetlifyContracts2.Deploys`

- `cancel(deployId:)`: `POST /api/v1/deploys/{deployId}/cancel`
- `get(deployId:)`: `GET /api/v1/deploys/{deployId}`
- `delete(deployId:)`: `DELETE /api/v1/deploys/{deployId}`
- `lock(deployId:)`: `POST /api/v1/deploys/{deployId}/lock`
- `unlock(deployId:)`: `POST /api/v1/deploys/{deployId}/unlock`
- `createPluginRun(deployId:_:)`: `POST /api/v1/deploys/{deployId}/plugin_runs`

### `NetlifyContracts2.Deploys.EdgeFunctions`

- `upload(deployId:codeSha:_:_:)`: `PUT /api/v1/deploys/{deployId}/edge_functions/{codeSha}`

### `NetlifyContracts2.Deploys.Files`

- `list(deployId:)`: `GET /api/v1/deploys/{deployId}/files`
- `get(deployId:path:_:)`: `GET /api/v1/deploys/{deployId}/files/{path}`
- `upload(deployId:path:_:_:)`: `PUT /api/v1/deploys/{deployId}/files/{path}`

### `NetlifyContracts2.Deploys.Functions`

- `upload(deployId:name:_:_:_:)`: `PUT /api/v1/deploys/{deployId}/functions/{name}`

### `NetlifyContracts2.Deploys.Server`

- `upload(deployId:codeSha:_:_:_:)`: `PUT /api/v1/deploys/{deployId}/server/{codeSha}`

### `NetlifyContracts2.Deploys.ValidationsReport`

- `update(deployId:_:)`: `PATCH /api/v1/deploys/{deployId}/validations_report`

### `NetlifyContracts2.DnsZones`

- `list(_:)`: `GET /api/v1/dns_zones`
- `create(_:)`: `POST /api/v1/dns_zones`
- `get(zoneId:)`: `GET /api/v1/dns_zones/{zoneId}`
- `delete(zoneId:)`: `DELETE /api/v1/dns_zones/{zoneId}`

### `NetlifyContracts2.DnsZones.DnsRecords`

- `list(zoneId:)`: `GET /api/v1/dns_zones/{zoneId}/dns_records`
- `create(zoneId:_:)`: `POST /api/v1/dns_zones/{zoneId}/dns_records`
- `get(zoneId:dnsRecordId:)`: `GET /api/v1/dns_zones/{zoneId}/dns_records/{dnsRecordId}`
- `delete(zoneId:dnsRecordId:)`: `DELETE /api/v1/dns_zones/{zoneId}/dns_records/{dnsRecordId}`

### `NetlifyContracts2.DnsZones.Transfer`

- `run(zoneId:_:)`: `PUT /api/v1/dns_zones/{zoneId}/transfer`

### `NetlifyContracts2.Forms.Submissions`

- `list(formId:_:)`: `GET /api/v1/forms/{formId}/submissions`

### `NetlifyContracts2.Hooks`

- `list(_:)`: `GET /api/v1/hooks`
- `create(_:_:)`: `POST /api/v1/hooks`
- `get(hookId:)`: `GET /api/v1/hooks/{hookId}`
- `update(hookId:_:)`: `PUT /api/v1/hooks/{hookId}`
- `delete(hookId:)`: `DELETE /api/v1/hooks/{hookId}`
- `enable(hookId:)`: `POST /api/v1/hooks/{hookId}/enable`

### `NetlifyContracts2.Hooks.Types`

- `list(_:)`: `GET /api/v1/hooks/types`

### `NetlifyContracts2.Members`

- `list(accountSlug:)`: `GET /api/v1/{accountSlug}/members`
- `create(accountSlug:_:)`: `POST /api/v1/{accountSlug}/members`
- `get(accountSlug:memberId:)`: `GET /api/v1/{accountSlug}/members/{memberId}`
- `update(accountSlug:memberId:_:)`: `PUT /api/v1/{accountSlug}/members/{memberId}`
- `delete(accountSlug:memberId:)`: `DELETE /api/v1/{accountSlug}/members/{memberId}`

### `NetlifyContracts2.Oauth.Tickets`

- `create(_:_:)`: `POST /api/v1/oauth/tickets`
- `get(ticketId:)`: `GET /api/v1/oauth/tickets/{ticketId}`
- `exchange(ticketId:)`: `POST /api/v1/oauth/tickets/{ticketId}/exchange`

### `NetlifyContracts2.Purge`

- `create(_:)`: `POST /api/v1/purge`

### `NetlifyContracts2.Services`

- `list(_:)`: `GET /api/v1/services/`
- `get(addonName:)`: `GET /api/v1/services/{addonName}`

### `NetlifyContracts2.Services.Manifest`

- `get(addonName:)`: `GET /api/v1/services/{addonName}/manifest`

### `NetlifyContracts2.Submissions`

- `list(submissionId:_:)`: `GET /api/v1/submissions/{submissionId}`
- `delete(submissionId:)`: `DELETE /api/v1/submissions/{submissionId}`

### `NetlifyContracts2.User`

- `get()`: `GET /api/v1/user`

## Laws

- `Netlify.API.Laws.reads(_:)`

## Left out

- A new site from a ZIP file (`POST /sites` with `application/zip`), which the description does not state.
- The `Link` header of a paged list. Page with `page` and `perPage`.
- When a call may be made again after status 429, which Netlify says in the header `X-RateLimit-Reset`.
- Netlify's other interfaces, such as Identity and Git Gateway of a site, which the description does not hold.

## Notice

`Tests/Fixtures/swagger.yml` is Netlify's own description of its API, copied unchanged from [netlify/open-api](https://github.com/netlify/open-api/blob/d9d0dcda713f47b674d37f93949c8c3895f4226b/swagger.yml). It keeps its own licence, the MIT License in `Tests/Fixtures/LICENSE`; the licences of this package cover only what we add. This package is independent of Netlify, which neither makes nor endorses it.

`swift run --traits Generator "Netlify Generator" generate --description Tests/Fixtures/swagger.yml` writes the code again, and `coverage` in the place of `generate` lists what is missing.
