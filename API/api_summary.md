# API Summary

## What is a REST API?
A REST API is a way for programs to talk to each other over the internet using HTTP. A client sends a request to a URL (for example with GET), and the server replies with data, usually in JSON format. Each URL represents a resource, such as a user or a list of posts.

## HTTP Status Codes Observed
- **200 OK**: the request succeeded and the server returned the data. I saw this when fetching my GitHub profile.
- **404 Not Found**: the requested resource does not exist. I saw this when I asked for a GitHub user that does not exist.

## jq Filter Used
`jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'`

- `jq` is a command-line tool that reads and filters JSON.
- `{ ... }` builds a new JSON object containing only the fields I choose.
- `name:.name` creates a key called `name` and fills it with the `.name` field of the input.
- `repos:.public_repos` takes the number of public repositories.
- `followers:.followers` takes the follower count.
- `joined:.created_at` takes the account creation date.
