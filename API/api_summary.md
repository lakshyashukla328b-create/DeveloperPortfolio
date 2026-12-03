# API Interaction Summary

## 1. What is a REST API?

A REST API (Representational State Transfer Application Programming Interface) allows different software applications to communicate with each other over the internet using HTTP methods. It enables clients to request and exchange data with servers, commonly using JSON format.

## 2. HTTP Status Codes

During API interaction, the following HTTP status codes were observed:

- **200 OK:** Indicates that the request was successful and the server returned the requested data.
- **404 Not Found:** Indicates that the requested resource could not be found on the server.

## 3. jq Filter Used

The following jq filter was used to extract specific information from the GitHub profile JSON response:

```bash
cat API/github_profile.json | jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'
```

### Explanation of the Filter

- **name:.name** – Extracts the GitHub user's name.
- **repos:.public_repos** – Extracts the total number of public repositories.
- **followers:.followers** – Extracts the number of followers.
- **joined:.created_at** – Extracts the GitHub account creation date.

The jq command creates a new JSON object containing only the selected fields from the original API response.

## 4. APIs Used

1. **GitHub REST API:** Used to fetch my GitHub profile information.
2. **JSONPlaceholder API:** Used to fetch sample posts in JSON format.

### Conclusion

Through this task, I learned how to fetch data from REST APIs using curl, save JSON responses, extract specific information using jq, and understand HTTP response status codes.