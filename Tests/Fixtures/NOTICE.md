# Notice

`swagger.yml` in this folder is the description of Netlify's API, copied unchanged from
https://github.com/netlify/open-api on `master`. The weekly update (`.github/workflows/update.yml`) copies it again, from the address in `source.json`, so the history of the file says when its copy was made.
It is licensed under the MIT Licence, Copyright (c) 2016 Netlify,
the text of which is in `LICENSE`, unchanged from there; the update stops when that text changes.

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
