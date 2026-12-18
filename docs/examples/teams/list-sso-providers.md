```swift
import Appwrite

let client = Client()
    .setEndpoint("https://<REGION>.cloud.appwrite.io/v1") // Your API Endpoint
    .setProject("<YOUR_PROJECT_ID>") // Your project ID
    .setKey("<YOUR_API_KEY>") // Your secret API key

let teams = Teams(client)

let ssoProviderList = try await teams.listSSOProviders(
    teamId: "<TEAM_ID>",
    queries: [], // optional
    total: false // optional
)

```
