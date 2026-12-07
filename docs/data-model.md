# Data model (Firestore plan)

Firestore stores data as **collections** (like folders) of **documents** (like records). This is the plan we'll follow from step 2. The Dart classes in `lib/models/` match these shapes.

| Collection | One document is… | Main fields |
|---|---|---|
| `users/{uid}` | A signed-in person | `role` (`manager` or `worker`), `name`, `phone`, `createdAt`, `fcmTokens` (for push notifications) |
| `workerProfiles/{uid}` | A part-timer's public profile | `name`, `homeArea`, `preferredLocations[]`, `preferredJobTypes[]`, `rating`, `ratingCount`, `jobsCompleted`, `about`, `photoUrl` |
| `companies/{uid}` | A manager's company details | `companyName`, `contactName`, `phone` |
| `campaigns/{campaignId}` | A vacancy | `managerId`, `title`, `company`, `jobType`, `location`, `startsAt`, `endsAt`, `payType` (`perHour`/`perJob`), `payAmount`, `headcount`, `filledCount`, `budget`, `description`, `status` (`open`/`filled`/`closed`) |
| `campaigns/{id}/applications/{workerId}` | A worker's bid on that campaign | `workerId`, `appliedAt`, `status` (`applied`/`selected`/`notSelected`) |
| `chats/{campaignId}/messages/{messageId}` | A group chat message | `senderId`, `text`, `sentAt` |
| `ratings/{ratingId}` | A manager rating a worker after a job | `campaignId`, `workerId`, `managerId`, `stars`, `comment` |

Rules we'll enforce later with Firestore security rules:
- Only the manager who owns a campaign can change it or select applicants.
- Only managers set pay. Workers can only create their own application.
- Only the manager and selected workers can read a campaign's chat.
