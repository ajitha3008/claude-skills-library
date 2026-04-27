---
name: api-docs-writer
description: >
  Generates clean, structured API documentation from function signatures, endpoint
  specs, code snippets, or plain descriptions. Use this skill whenever the user
  asks to "document this function", "write API docs", "generate docs for this endpoint",
  "write a docstring", "create OpenAPI spec", "document this class/method/route",
  or pastes code and says "document this" or "add docs". Also trigger for JSDoc,
  TSDoc, Sphinx, or any language-specific doc format requests. Always use this
  skill for any API or code documentation task — do not attempt without it.
---

# API Documentation Writer

Produces professional, consistently formatted API documentation modelled on the
Zoom Developer Docs style — clear hierarchy, labelled sections, typed parameter
tables, fenced code examples, and explicit status/error tables.

---

## Input the user should provide

Ask for anything missing before generating:

| Field | Required | Example |
|---|---|---|
| **Endpoint / function / code** | Yes | Paste the route, signature, or description |
| **HTTP method + path** | Yes (for REST) | `GET /meetings/{meetingId}/summary` |
| **Description** | Yes | What the endpoint does in one sentence |
| **Auth / scopes** | No | Bearer token, OAuth scope names |
| **Path parameters** | No | Variable segments in the URL path |
| **Query parameters** | No | Optional/required URL params |
| **Request body** | No | JSON fields with types |
| **Response body** | No | Shape of the success response |
| **Error codes** | No | Known 4XX/5XX codes and messages |
| **Doc format** | No | REST Markdown / OpenAPI YAML / JSDoc / Docstring |

If format is not specified, infer from context:
- REST endpoint → Zoom-style Markdown reference (default)
- Python function → Google-style docstring
- TypeScript/JavaScript → TSDoc / JSDoc
- Multiple endpoints → Full Markdown reference with sections

---

## Formatting Rules — Follow These Exactly

### Rule 1 — Endpoint title
Always an H2 with the HTTP method badge and full path:
```
## `GET /meetings/{meetingId}/summary`
```

### Rule 2 — One-line description
Plain sentence immediately below the title — no heading, no bold:
```
Retrieves the AI-generated summary for a completed meeting.
```

### Rule 3 — Info callout (optional)
Use a blockquote for important notices, prerequisites, or rate-limit warnings:
```
> **Note:** This endpoint requires the meeting host's OAuth token.
> The meeting must have AI Companion enabled to generate a summary.
```

### Rule 4 — Section headings
All sections use `###` H3 — never H2 or H4:
```
### Path parameters
### Query parameters
### Request headers
### Scopes
### Request body
### Response body
### Example request
### Example response
### Status codes
### Error codes
```

Only include sections that have content. Never output an empty section.

### Rule 5 — Parameter tables
Every parameter section uses this exact 4-column table. No exceptions:

```
### Path parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `meetingId` | `string` | **Required** | The meeting's ID or UUID. If the UUID begins with `/` or contains `//`, double-encode it. |
```

Rules for parameter tables:
- Parameter names always in backticks: `paramName`
- Types always in backticks: `string`, `integer`, `boolean`, `array`, `object`
- Required field: use **Required** (bold) or *Optional* (italic) — never plain text
- Defaults: append `Default: X` to the description when applicable
- Enums: list allowed values inline: `Allowed values: active, inactive`

### Rule 6 — Headers table
```
### Request headers

| Header | Value | Required |
|---|---|---|
| `Authorization` | `Bearer <access_token>` | **Required** |
| `Content-Type` | `application/json` | **Required** for POST/PATCH/PUT |
```

### Rule 7 — Scopes
List each required scope on its own line with a code span:
```
### Scopes

- `meeting:read` — Read meeting details
- `meeting:read:admin` — Read meeting details for all users in the account
```

### Rule 8 — Request / Response body
Use a fenced JSON block with a descriptive label above it, then a parameter table below:

```
### Request body

**Content type:** `application/json`

```json
{
  "topic": "Weekly Sync",
  "type": 2,
  "start_time": "2026-04-26T10:00:00Z",
  "duration": 60
}
```

| Field | Type | Required | Description |
|---|---|---|---|
| `topic` | `string` | **Required** | Meeting topic displayed to participants. Max 200 characters. |
| `type` | `integer` | *Optional* | Meeting type. `1` = instant, `2` = scheduled. Default: `2` |
| `start_time` | `string` | *Optional* | Start time in ISO 8601 UTC format: `yyyy-MM-ddTHH:mm:ssZ` |
| `duration` | `integer` | *Optional* | Duration in minutes. Default: `60` |
```

### Rule 9 — Example request
Always use a labelled `shell` fenced block with `curl`. Include all required headers:

```
### Example request

```shell
curl -X GET "https://api.zoom.us/v2/meetings/93398114182/summary" \
  -H "Authorization: Bearer <access_token>" \
  -H "Content-Type: application/json"
```
```

For POST/PATCH with a body:
```shell
curl -X POST "https://api.zoom.us/v2/users/me/meetings" \
  -H "Authorization: Bearer <access_token>" \
  -H "Content-Type: application/json" \
  -d '{
    "topic": "Weekly Sync",
    "type": 2,
    "start_time": "2026-04-26T10:00:00Z",
    "duration": 60
  }'
```

### Rule 10 — Example response
Label with the HTTP status, then a fenced `json` block:

```
### Example response

**`200 OK`**

```json
{
  "meeting_host_id": "30R7kT7bTIKSNUFEuH_Qlg",
  "meeting_host_email": "host@example.com",
  "meeting_uuid": "4444AAAiAAAAAiAiAiiAii==",
  "meeting_id": 93398114182,
  "meeting_topic": "Weekly Sync",
  "meeting_start_time": "2026-04-26T10:00:00Z",
  "meeting_end_time": "2026-04-26T11:00:00Z",
  "summary_start_time": "2026-04-26T10:01:00Z",
  "summary_end_time": "2026-04-26T10:59:00Z",
  "summary_created_time": "2026-04-26T11:02:30Z",
  "summary_last_modified_time": "2026-04-26T11:02:30Z",
  "audio_on_summary": true,
  "summary_overview": "The team discussed Q2 roadmap priorities and assigned owners to the top 5 initiatives.",
  "summary_details": [
    {
      "label": "Quick recap",
      "summary": "Reviewed Q2 goals, assigned action items, confirmed next meeting."
    }
  ],
  "next_steps": [
    "Alex to finalize the API spec by May 1",
    "Sara to share updated designs by April 30"
  ],
  "edited_summary": ""
}
```
```

### Rule 11 — Status codes table
Always a clean 2-column table:

```
### Status codes

| Code | Description |
|---|---|
| `200 OK` | Request succeeded. Response body contains the summary. |
| `204 No Content` | Request succeeded. No response body. |
| `400 Bad Request` | Invalid request — check the request body or parameters. |
| `401 Unauthorized` | Missing or invalid access token. |
| `403 Forbidden` | Authenticated user does not have permission to access this resource. |
| `404 Not Found` | Meeting not found or summary not available for this meeting. |
| `429 Too Many Requests` | Rate limit exceeded. Check `Retry-After` response header. |
```

### Rule 12 — Error codes table (when known)
```
### Error codes

| Code | Message | Resolution |
|---|---|---|
| `3001` | Meeting not found | Verify the `meetingId` is correct and double-encode UUIDs containing `/` |
| `3000` | Cannot access meeting info | Ensure you have the required OAuth scope and the meeting belongs to your account |
| `200` | Only available for paid accounts | Upgrade to a paid Zoom plan to access this feature |
```

---

## Python docstring format (Google style)

Use this when the input is a Python function:

```python
def function_name(param1: str, param2: int = 0) -> dict:
    """One-line summary of what the function does.

    Longer description if needed. Explain side effects,
    important behaviour, or context here.

    Args:
        param1 (str): Description of param1.
        param2 (int, optional): Description of param2. Defaults to 0.

    Returns:
        dict: Description of what is returned.
            - key1 (str): What key1 contains.
            - key2 (bool): What key2 indicates.

    Raises:
        ValueError: When param1 is empty.
        TypeError: When param2 is not an integer.

    Example:
        >>> result = function_name("hello", param2=5)
        >>> print(result["key1"])
        'hello_processed'
    """
```

---

## TSDoc / JSDoc format

Use this when the input is TypeScript or JavaScript:

```typescript
/**
 * One-line summary of what the function does.
 *
 * @param param1 - Description of param1
 * @param param2 - Description of param2 (optional, defaults to 0)
 * @returns Description of the return value
 * @throws {Error} When param1 is invalid
 *
 * @example
 * ```typescript
 * const result = functionName("hello", 5);
 * console.log(result); // { key: "value" }
 * ```
 */
```

---

## OpenAPI 3.0 YAML format

Use this when the user explicitly requests OpenAPI/Swagger:

```yaml
/meetings/{meetingId}/summary:
  get:
    summary: Get meeting summary
    description: Retrieves the AI-generated summary for a completed meeting.
    operationId: getMeetingSummary
    tags:
      - summaries
    security:
      - OAuth2:
          - meeting:read
    parameters:
      - name: meetingId
        in: path
        required: true
        description: The meeting ID or UUID. Double-encode UUIDs containing `/`.
        schema:
          type: string
    responses:
      '200':
        description: Meeting summary retrieved successfully.
        content:
          application/json:
            schema:
              type: object
              properties:
                meeting_id:
                  type: integer
                  description: The meeting ID.
                summary_overview:
                  type: string
                  description: High-level overview of the meeting.
                next_steps:
                  type: array
                  items:
                    type: string
                  description: Action items identified during the meeting.
      '404':
        description: Meeting not found or summary not available.
```

---

## Complete REST endpoint example

**Input:**
```
Endpoint: GET /meetings/{meetingId}/summary
Description: Get the AI-generated summary for a completed meeting
Auth: Bearer token, scope: meeting:read or meeting:read:admin
Path param: meetingId (string, required)
```

**Output:**

---

## `GET /meetings/{meetingId}/summary`

Retrieves the AI-generated summary for a completed meeting, including overview, detailed topics, and next steps.

> **Note:** The meeting must have had AI Companion enabled and sufficient duration for a summary to be generated. The authenticated user must be the meeting host or have `meeting:read:admin` scope.

### Path parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `meetingId` | `string` | **Required** | The meeting's ID or double-encoded UUID. If the UUID begins with `/` or contains `//`, double-encode it before use. |

### Request headers

| Header | Value | Required |
|---|---|---|
| `Authorization` | `Bearer <access_token>` | **Required** |

### Scopes

- `meeting:read` — Access the authenticated user's meeting summaries
- `meeting:read:admin` — Access meeting summaries for all users in the account

### Example request

```shell
curl -X GET "https://api.zoom.us/v2/meetings/93398114182/summary" \
  -H "Authorization: Bearer <access_token>"
```

### Example response

**`200 OK`**

```json
{
  "meeting_host_id": "30R7kT7bTIKSNUFEuH_Qlg",
  "meeting_host_email": "host@example.com",
  "meeting_uuid": "4444AAAiAAAAAiAiAiiAii==",
  "meeting_id": 93398114182,
  "meeting_topic": "Weekly Sync",
  "meeting_start_time": "2026-04-26T10:00:00Z",
  "meeting_end_time": "2026-04-26T11:00:00Z",
  "summary_overview": "The team reviewed Q2 roadmap priorities and agreed on key action items.",
  "summary_details": [
    {
      "label": "Quick recap",
      "summary": "Reviewed Q2 goals and confirmed owners for top initiatives."
    }
  ],
  "next_steps": [
    "Alex to finalize the API spec by May 1",
    "Sara to share updated designs by April 30"
  ]
}
```

### Response body

| Field | Type | Description |
|---|---|---|
| `meeting_host_id` | `string` | User ID of the meeting host. |
| `meeting_host_email` | `string` | Email address of the meeting host. |
| `meeting_uuid` | `string` | Unique UUID for this specific meeting instance. |
| `meeting_id` | `integer` | The meeting ID. |
| `meeting_topic` | `string` | The meeting topic. |
| `meeting_start_time` | `string` | Meeting start time in ISO 8601 UTC format. |
| `meeting_end_time` | `string` | Meeting end time in ISO 8601 UTC format. |
| `summary_overview` | `string` | High-level AI-generated overview of the meeting. |
| `summary_details` | `array` | Array of topic sections. Each object contains `label` and `summary`. |
| `next_steps` | `array[string]` | Action items identified during the meeting. |

### Status codes

| Code | Description |
|---|---|
| `200 OK` | Summary retrieved successfully. |
| `400 Bad Request` | Invalid meeting ID format. |
| `401 Unauthorized` | Missing or expired access token. |
| `403 Forbidden` | User does not have permission to access this meeting's summary. |
| `404 Not Found` | Meeting not found or no summary available. |

### Error codes

| Code | Message | Resolution |
|---|---|---|
| `3001` | Meeting not found | Verify the `meetingId` and double-encode UUIDs containing `/` or `//` |
| `3000` | Cannot access meeting info | Confirm required scopes are granted and the meeting belongs to your account |

---

## Quality checklist

Before outputting any API doc, verify:

- [ ] Endpoint title is `##` H2 with method and path in backticks
- [ ] One-line description immediately follows the title (no heading)
- [ ] All sections use `###` H3 headings — no H2 or H4 for sections
- [ ] All parameter tables have 4 columns: Parameter, Type, Required, Description
- [ ] Parameter names and types are in backticks
- [ ] Required fields use **Required** (bold), optional use *Optional* (italic)
- [ ] Example request uses `curl` in a fenced `shell` block
- [ ] Example response is labelled with the HTTP status code
- [ ] Response body is a fenced `json` block followed by a field table
- [ ] Status codes table uses 2 columns: Code, Description
- [ ] Error codes table uses 3 columns: Code, Message, Resolution
- [ ] No empty sections included
