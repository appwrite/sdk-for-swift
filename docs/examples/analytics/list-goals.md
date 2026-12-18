```swift
import Appwrite

let client = Client()
    .setEndpoint("https://<REGION>.cloud.appwrite.io/v1") // Your API Endpoint
    .setProject("<YOUR_PROJECT_ID>") // Your project ID
    .setKey("<YOUR_API_KEY>") // Your secret API key

let analytics = Analytics(client)

let analyticsGoalList = try await analytics.listGoals(
    propertyId: "<PROPERTY_ID>",
    queries: [], // optional
    search: "<SEARCH>", // optional
    total: false // optional
)

```
