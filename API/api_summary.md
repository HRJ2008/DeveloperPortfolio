# REST API Interaction Summary

## What is a REST API?

A REST API is a web interface that allows applications to exchange representations of resources through standard HTTP methods and URLs. A client sends a request to an endpoint, and the server returns a response, commonly encoded as JSON.

## APIs and status codes

- GitHub Users API: `https://api.github.com/users/HRJ2008`
- JSONPlaceholder Posts API: `https://jsonplaceholder.typicode.com/posts`
- **200 OK:** The request succeeded and the requested data was returned. Observed on both the GitHub profile and the JSONPlaceholder posts endpoints.
- **404 Not Found:** The resource does not exist at the requested URL. Observed when requesting JSONPlaceholder post `1000000`.

## jq filters

```bash
jq '{name: .name, repos: .public_repos, followers: .followers, joined: .created_at}' API/github_profile.json
```

`.name` reads the display name, `.public_repos` reads the public repository count, `.followers` reads the follower count, and `.created_at` reads the account creation time. The output labels `repos` and `joined` make two of those fields easier to read.

```bash
jq length API/sample_posts.json
```

The `length` filter counts elements in the top-level array. The saved response contains **100 posts**.

Run `python3 API/inspect_responses.py` to validate the saved response shapes and print the same profile fields and post count.

