```swift
import Appwrite

let client = Client()
    .setEndpoint("https://<REGION>.cloud.appwrite.io/v1") // Your API Endpoint
    .setProject("<YOUR_PROJECT_ID>") // Your project ID
    .setKey("<YOUR_API_KEY>") // Your secret API key

let logs = Logs(client)

let runtimeLogList = try await logs.list(
    resourceType: "functions", // optional
    resourceId: "<RESOURCE_ID>", // optional
    queries: [], // optional
    total: false // optional
)

```
