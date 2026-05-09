# API Reference

Base URL: `http://localhost:3000/api/v1`

All protected endpoints require the following header:

```
Authorization: Bearer <token>
```

Tokens are obtained from the login endpoint and expire after 7 days by default (configurable via `JWT_EXPIRES_IN` in `.env`).

---

## Table of Contents

- [Authentication](#authentication)
  - [Register](#register)
  - [Login](#login)
- [Bills](#bills)
  - [List Bills](#list-bills)
  - [Create Bill](#create-bill)
  - [Update Bill](#update-bill)
  - [Delete Bill](#delete-bill)
  - [Archive Bill](#archive-bill)
  - [Upload Receipt](#upload-receipt)
- [Health Check](#health-check)
- [Error Reference](#error-reference)

---

## Authentication

### Register

Create a new user account.

```
POST /auth/register
```

**Request body**

```json
{
  "name": "Prachi Satbhai",
  "email": "prachi@example.com",
  "password": "securepassword123"
}
```

| Field | Type | Required | Notes |
|---|---|---|---|
| `name` | string | Yes | Display name, 2–100 characters |
| `email` | string | Yes | Must be a valid email, unique per account |
| `password` | string | Yes | Minimum 8 characters |

**Response — 201 Created**

```json
{
  "message": "Account created successfully.",
  "user": {
    "id": "clx1abc2def",
    "name": "Prachi Satbhai",
    "email": "prachi@example.com",
    "createdAt": "2024-01-15T10:30:00.000Z"
  },
  "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9..."
}
```

---

### Login

Authenticate an existing user and receive a JWT.

```
POST /auth/login
```

**Request body**

```json
{
  "email": "prachi@example.com",
  "password": "securepassword123"
}
```

**Response — 200 OK**

```json
{
  "message": "Login successful.",
  "user": {
    "id": "clx1abc2def",
    "name": "Prachi Satbhai",
    "email": "prachi@example.com"
  },
  "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9..."
}
```

---

## Bills

### List Bills

Retrieve all bills belonging to the authenticated user.

```
GET /bills
```

**Query parameters (all optional)**

| Parameter | Type | Description |
|---|---|---|
| `status` | `pending` or `archived` | Filter by bill status. Omit to return all bills. |
| `category` | string | Filter by category name (case-insensitive) |

**Response — 200 OK**

```json
{
  "bills": [
    {
      "id": "clx2xyz789",
      "title": "Electricity Bill",
      "amount": 1250.00,
      "dueDate": "2024-02-01T00:00:00.000Z",
      "category": "Utilities",
      "status": "pending",
      "notes": "Summer month — expect higher",
      "receiptUrl": null,
      "createdAt": "2024-01-10T08:00:00.000Z",
      "updatedAt": "2024-01-10T08:00:00.000Z"
    }
  ],
  "count": 1
}
```

---

### Create Bill

Add a new bill for the authenticated user.

```
POST /bills
```

**Request body**

```json
{
  "title": "Electricity Bill",
  "amount": 1250.00,
  "dueDate": "2024-02-01",
  "category": "Utilities",
  "notes": "Summer month — expect higher"
}
```

| Field | Type | Required | Notes |
|---|---|---|---|
| `title` | string | Yes | 1–255 characters |
| `amount` | number | Yes | Must be greater than 0 |
| `dueDate` | string (ISO date) | Yes | Format: `YYYY-MM-DD` |
| `category` | string | No | Free-text category label |
| `notes` | string | No | Optional notes, max 1000 characters |

**Response — 201 Created**

```json
{
  "message": "Bill created.",
  "bill": {
    "id": "clx2xyz789",
    "title": "Electricity Bill",
    "amount": 1250.00,
    "dueDate": "2024-02-01T00:00:00.000Z",
    "category": "Utilities",
    "status": "pending",
    "notes": "Summer month — expect higher",
    "receiptUrl": null,
    "createdAt": "2024-01-10T08:00:00.000Z",
    "updatedAt": "2024-01-10T08:00:00.000Z"
  }
}
```

---

### Update Bill

Update the details of an existing bill. Only fields provided in the request body are updated.

```
PUT /bills/:id
```

**URL parameter**

| Parameter | Description |
|---|---|
| `id` | The bill's ID from the list response |

**Request body** (all fields optional)

```json
{
  "title": "Electricity Bill - February",
  "amount": 1400.00,
  "dueDate": "2024-02-05",
  "category": "Utilities",
  "notes": "Updated estimate"
}
```

**Response — 200 OK**

```json
{
  "message": "Bill updated.",
  "bill": { ... }
}
```

---

### Delete Bill

Permanently delete a bill and its associated receipt (if any).

```
DELETE /bills/:id
```

**Response — 200 OK**

```json
{
  "message": "Bill deleted."
}
```

---

### Archive Bill

Mark a bill as paid. The bill moves from the active list to the archive.

```
PATCH /bills/:id/archive
```

**Response — 200 OK**

```json
{
  "message": "Bill archived.",
  "bill": {
    "id": "clx2xyz789",
    "status": "archived",
    ...
  }
}
```

---

### Upload Receipt

Attach a receipt image to a bill. Replaces any previously uploaded receipt for that bill.

```
POST /bills/:id/receipt
Content-Type: multipart/form-data
```

**Form field**

| Field | Type | Notes |
|---|---|---|
| `receipt` | file | Accepted formats: JPEG, PNG, WEBP. Max size: 5 MB. |

**Response — 200 OK**

```json
{
  "message": "Receipt uploaded.",
  "receiptUrl": "/uploads/receipts/clx2xyz789-1705574400000.jpg"
}
```

---

## Health Check

```
GET /health
```

No authentication required. Used by Docker Compose and monitoring tools to confirm the server is running.

**Response — 200 OK**

```json
{
  "status": "ok",
  "uptime": "2h 14m",
  "environment": "development"
}
```

---

## Error Reference

All errors follow this shape:

```json
{
  "error": {
    "code": "VALIDATION_ERROR",
    "message": "Human-readable description of the problem.",
    "details": [ ... ]
  }
}
```

| HTTP Status | Code | When it occurs |
|---|---|---|
| 400 | `VALIDATION_ERROR` | Request body failed validation (missing required fields, wrong types, etc.) |
| 401 | `UNAUTHORIZED` | No token provided, or the token is invalid |
| 403 | `FORBIDDEN` | Token is valid but the user does not own the requested resource |
| 404 | `NOT_FOUND` | The requested bill ID does not exist |
| 409 | `CONFLICT` | Email already registered (on register) |
| 413 | `FILE_TOO_LARGE` | Receipt image exceeds the 5 MB limit |
| 415 | `UNSUPPORTED_MEDIA_TYPE` | Receipt file format is not JPEG, PNG, or WEBP |
| 500 | `INTERNAL_ERROR` | Unexpected server error — check backend logs |
