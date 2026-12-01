# AUD-426 — Pinterest Trial, API Sandbox and video requirements

**Date:** 2026-12-01  
**Reviewed PR:** #106, head `9f465410d6331d764ef4c602a7ca001bdc2f4bd3` (open, not merged)

## Verified distinction

Pinterest uses the word “Sandbox” for two different concepts that must not be conflated:

1. **Trial access tier** is the app's API access level after Pinterest approves the app. Trial API requests use the regular API environment. Trial can create Pins and Boards, but those objects are visible only to their creator and Pinterest describes them as Sandbox entities. Trial's main differences from Standard are rate limits and creator-only visibility.
2. **API Sandbox environment** is a separate API host, `api-sandbox.pinterest.com`, with a separate Sandbox token. A production token cannot be used against that host and a Sandbox token cannot be used against production. Pinterest's Sandbox endpoint list includes Create Pin and media endpoints, but its explicit limitation says **video Pins cannot be created in API Sandbox**.

Official sources (checked 2026-12-01):
- Access tiers: https://developers.pinterest.com/docs/key-concepts/access-tiers/ — Trial table says Create Pins/Boards are allowed but creator-only; lines 50–60 explain creator-only entities and the Standard-upgrade video.
- API Sandbox: https://developers.pinterest.com/docs/developer-tools/sandbox/ — separate token/host and explicit no-video-Pins limitation (page lines 628–681).
- Create boards and Pins: https://developers.pinterest.com/docs/work-with-organic-content-and-users/create-boards-and-pins/ — organic video Pin upload flow.
- Official Pin specs: https://help.pinterest.com/en/article/review-pin-specs — current video specs.

## Standard access verification video is not a video Pin

Pinterest's Standard upgrade documentation asks for a **video recording of the app completing an action using the Pinterest API**. It says the review checks that the app sends users through OAuth appropriately and does not store sensitive information; the denial guidance specifically requires the demo to show the authentication flow and a live Pinterest integration. The official access-tier page does not specify a codec, resolution, duration, or file-size requirement for that *app demo recording*. Do not apply video-Pin upload constraints to the review recording.

A safe PinPosy demo sequence should therefore show:
1. The user starts Pinterest connection from PinPosy.
2. Pinterest's own OAuth consent page opens; the user authorizes the requested scopes.
3. The user returns to PinPosy and sees the connected Pinterest account.
4. The user selects a board and publishes a test Pin through the API.
5. PinPosy displays the API-confirmed result and does not expose tokens or ask the user for their Pinterest password.

This is a preparation outline, not proof that the app has passed Pinterest review.

## Organic video Pin upload requirements (separate from the review recording)

Pinterest's current help page states:
- Web file types: `.MP4`, `.M4V`; Android/iOS: `.MP4`, `.MOV`, `.M4V`.
- Video encoding: H.264 or H.265.
- Duration: 4 seconds minimum, 5 minutes maximum.
- Aspect ratio: 9:16 / 1080×1920 recommended for full-bleed; also lists 1:2, 2:3, 3:4, 4:5 and 1:1.
- Title: 100 characters max; description: up to 800 characters.

The API video-Pin flow registers media (`POST /v5/media`, `media_type: "video"`), uploads to the returned signed upload URL with all supplied form fields, polls `GET /v5/media/{media_id}` until succeeded, then calls `POST /v5/pins` with `media_source.source_type = "video_id"`, `media_id` and a `cover_image_url`. The docs require the cover image as well as the video. The API Sandbox's no-video restriction means this flow must not be tested against `api-sandbox.pinterest.com`.

The official help page does not state a maximum file size for organic video Pins in the current table; do not hard-code a 2 GB limit based solely on older/third-party or advertising documents without checking the current endpoint schema and account access.

## PR #106 disposition

PR #106 implements the **separate API Sandbox environment**, not the Trial access tier itself. Its own description acknowledges that Trial-created Pins/Boards are creator-only Sandbox entities while using the regular API. This optional sandbox feature may be useful for image-Pin testing, but it is not the correct environment for testing video-Pin creation and is not a prerequisite for the Standard-upgrade demo.

The PR also adds migrations 168 and 169; main's migration verification chain is currently 010–167. Merging it requires revalidating/updating all migration replay workflows and scripts to 010–169, in addition to resolving its current backend check failures. It remains open and unmerged. Do not merge it solely to “enable Trial”.

## Next implementation decisions

- Keep Trial integration on the regular Pinterest API host and use Trial credentials/access; treat creator-only Pins/Boards as expected behavior.
- Keep API Sandbox strictly optional and separately named/labelled if PR #106 is continued.
- If API Sandbox is enabled, explicitly disable video-Pin creation there and explain why; test video upload only with an appropriately authorized Trial/production API environment and a permitted test account.
- Build a screen-recorded Standard-upgrade demo showing OAuth and a real API action; do not claim an upload-format spec for the review video where Pinterest publishes none.
- Before any live OAuth or Pin operation, obtain explicit owner authorization. No live Pinterest request, token use, account change or Pin creation was performed for this audit.
