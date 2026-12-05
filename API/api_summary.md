# REST API Interaction & JSON Parsing Summary

## 1. What is a REST API?

A REST API allows different applications to communicate over the internet using HTTP methods such as GET, POST, PUT and DELETE. It commonly transfers information in JSON format.

## 2. APIs Used

- GitHub REST API: Used to retrieve GitHub profile information.
- JSONPlaceholder API: Used to retrieve sample posts in JSON format.

## 3. HTTP Status Codes

- 200 OK: Request completed successfully.
- 404 Not Found: Requested resource could not be found.

## 4. JSON Parsing Using jq

The jq command was used to extract selected information from the GitHub profile JSON file.

Command:

```bash
jq '{name: .name, repos: .public_repos, followers: .followers, joined: .created_at}' API/github_profile.json
```

The command extracts:
- Name
- Public repositories
- Followers
- Account creation date

## 5. Conclusion

This activity provided practical experience with REST APIs, curl, JSON data handling, and jq for extracting information from API responses.
