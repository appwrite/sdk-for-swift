```swift
import Appwrite
import AppwriteEnums

let client = Client()
    .setEndpoint("https://<REGION>.cloud.appwrite.io/v1") // Your API Endpoint
    .setProject("<YOUR_PROJECT_ID>") // Your project ID
    .setKey("<YOUR_API_KEY>") // Your secret API key

let analytics = Analytics(client)

let analyticsGoal = try await analytics.updateGoal(
    propertyId: "<PROPERTY_ID>",
    goalId: "<GOAL_ID>",
    name: "<NAME>", // optional
    type: .event, // optional
    eventName: "<EVENT_NAME>", // optional
    pagePath: "<PAGE_PATH>", // optional
    queries: [] // optional
)

```
