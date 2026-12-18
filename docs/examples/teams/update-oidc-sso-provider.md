```swift
import Appwrite

let client = Client()
    .setEndpoint("https://<REGION>.cloud.appwrite.io/v1") // Your API Endpoint
    .setProject("<YOUR_PROJECT_ID>") // Your project ID
    .setKey("<YOUR_API_KEY>") // Your secret API key

let teams = Teams(client)

let ssoProvider = try await teams.updateOidcSsoProvider(
    teamId: "<TEAM_ID>",
    providerId: "<PROVIDER_ID>",
    name: "<NAME>",
    roles: [],
    clientId: "<CLIENT_ID>",
    clientSecret: "<CLIENT_SECRET>", // optional
    wellKnownURL: nil, // optional
    authorizationURL: nil, // optional
    tokenURL: nil, // optional
    userInfoURL: nil, // optional
    enabled: false // optional
)

```
