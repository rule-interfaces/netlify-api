# Notice

`swagger.yml` in this folder is the description of Netlify's API, copied unchanged from
https://github.com/netlify/open-api at commit `d9d0dcda713f47b674d37f93949c8c3895f4226b` (committed 17 December 2026).
It was copied on 28 December 2026. It is licensed under the MIT Licence, Copyright (c) 2016 Netlify,
the text of which is in `LICENSE`, unchanged from that commit.

The file was not changed by us. `profile.json` states, in `corrections`, what is read differently:

- `/api/v1/sites/{site_id}/env` is read as `/sites/{site_id}/env`, since the base path is already `/api/v1`.
- `POST /sites/{site_id}/deploys` also takes a ZIP file as `application/zip`, which Netlify's guide
  "Get started with the API" describes
  (https://docs.netlify.com/api-and-cli-guides/api-guides/get-started-with-api/).
- The `files`, `functions` and `edge_functions` of a deploy are maps from a name to its digest, as Netlify's
  own Go client sends them (`go/porcelain/deploy.go` in netlify/open-api).
- The providers of the AI Gateway are objects, so that their properties are read.

A path parameter that holds a file's path or a package's name keeps its slashes, as Netlify's own JavaScript
client sends it (`reserved`).
