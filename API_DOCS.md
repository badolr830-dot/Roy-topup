# API Documentation

## Base URL
```
http://localhost:5000/api
```

## Authentication
All protected routes require JWT token in Authorization header:
```
Authorization: Bearer <token>
```

---

## Auth Endpoints

### Register User
**POST** `/auth/register`

Request:
```json
{
  "username": "johndoe",
  "email": "john@example.com",
  "password": "securepass123"
}
```

Response:
```json
{
  "message": "User registered successfully",
  "token": "eyJhbGc...",
  "user": {
    "id": "507f1f77bcf86cd799439011",
    "username": "johndoe",
    "email": "john@example.com",
    "role": "user"
  }
}
```

### Login User
**POST** `/auth/login`

Request:
```json
{
  "email": "john@example.com",
  "password": "securepass123"
}
```

Response:
```json
{
  "message": "Login successful",
  "token": "eyJhbGc...",
  "user": {
    "id": "507f1f77bcf86cd799439011",
    "username": "johndoe",
    "email": "john@example.com",
    "role": "user",
    "diamonds": 0
  }
}
```

### Get Profile
**GET** `/auth/profile`

Headers: `Authorization: Bearer <token>`

Response:
```json
{
  "_id": "507f1f77bcf86cd799439011",
  "username": "johndoe",
  "email": "john@example.com",
  "diamonds": 500,
  "totalSpent": 50,
  "profile": {
    "firstName": "John",
    "lastName": "Doe",
    "phone": "+1234567890",
    "country": "USA"
  },
  "isVerified": true,
  "isBlocked": false,
  "lastLogin": "2024-12-02T10:30:00Z"
}
```

### Update Profile
**PUT** `/auth/profile`

Headers: `Authorization: Bearer <token>`

Request:
```json
{
  "firstName": "John",
  "lastName": "Doe",
  "phone": "+1234567890",
  "country": "USA",
  "avatar": "https://example.com/avatar.jpg"
}
```

Response:
```json
{
  "message": "Profile updated successfully",
  "user": { /* updated user object */ }
}
```

---

## Diamond Endpoints

### Get Diamond Packages
**GET** `/diamonds/packages`

Response:
```json
[
  {
    "_id": "507f1f77bcf86cd799439011",
    "name": "Starter Pack",
    "diamonds": 100,
    "price": 4.99,
    "bonus": 10,
    "currency": "USD",
    "description": "Great for beginners",
    "isActive": true,
    "displayOrder": 1
  }
]
```

### Purchase Diamonds
**POST** `/diamonds/purchase`

Headers: `Authorization: Bearer <token>`

Request:
```json
{
  "packageId": "507f1f77bcf86cd799439011",
  "paymentMethod": "stripe"
}
```

Response:
```json
{
  "message": "Diamonds purchased successfully",
  "transaction": {
    "_id": "507f1f77bcf86cd799439012",
    "userId": "507f1f77bcf86cd799439011",
    "type": "purchase",
    "diamonds": 110,
    "amount": 4.99,
    "status": "completed",
    "createdAt": "2024-12-02T10:30:00Z"
  },
  "user": {
    "diamonds": 110,
    "totalSpent": 4.99
  }
}
```

### Get Transaction History
**GET** `/diamonds/transactions?page=1&limit=10`

Headers: `Authorization: Bearer <token>`

Response:
```json
{
  "transactions": [
    {
      "_id": "507f1f77bcf86cd799439012",
      "type": "purchase",
      "amount": 4.99,
      "diamonds": 110,
      "status": "completed",
      "createdAt": "2024-12-02T10:30:00Z"
    }
  ],
  "total": 5,
  "currentPage": 1,
  "totalPages": 1
}
```

### Get Diamond Balance
**GET** `/diamonds/balance`

Headers: `Authorization: Bearer <token>`

Response:
```json
{
  "diamonds": 550,
  "totalSpent": 54.99
}
```

### Create Diamond Package (Admin)
**POST** `/diamonds/packages`

Headers: `Authorization: Bearer <admin-token>`

Request:
```json
{
  "name": "Premium Pack",
  "diamonds": 1000,
  "price": 49.99,
  "bonus": 200,
  "description": "Best value",
  "displayOrder": 1,
  "isActive": true
}
```

Response:
```json
{
  "message": "Diamond package created successfully",
  "package": { /* package object */ }
}
```

### Update Diamond Package (Admin)
**PUT** `/diamonds/packages/:id`

Headers: `Authorization: Bearer <admin-token>`

### Delete Diamond Package (Admin)
**DELETE** `/diamonds/packages/:id`

Headers: `Authorization: Bearer <admin-token>`

---

## Tournament Endpoints

### Get All Tournaments
**GET** `/tournaments?status=registration_open&category=casual&page=1&limit=12`

Query Parameters (optional):
- `status`: draft, registration_open, ongoing, completed, cancelled
- `category`: casual, competitive, premium
- `page`: page number
- `limit`: items per page

Response:
```json
{
  "tournaments": [
    {
      "_id": "507f1f77bcf86cd799439011",
      "name": "Grand Championship",
      "description": "Battle for glory",
      "type": "leaderboard",
      "status": "registration_open",
      "entryFee": 50,
      "maxParticipants": 100,
      "registeredCount": 45,
      "totalPrizePool": 10000,
      "startDate": "2024-12-10T00:00:00Z",
      "endDate": "2024-12-17T00:00:00Z"
    }
  ],
  "total": 12,
  "currentPage": 1,
  "totalPages": 1
}
```

### Get Tournament Details
**GET** `/tournaments/:id`

Response:
```json
{
  "_id": "507f1f77bcf86cd799439011",
  "name": "Grand Championship",
  "description": "Battle for glory",
  "type": "leaderboard",
  "status": "registration_open",
  "entryFee": 50,
  "maxParticipants": 100,
  "registeredCount": 45,
  "totalPrizePool": 10000,
  "prizes": [
    { "position": 1, "reward": 5000, "rewardType": "diamonds" },
    { "position": 2, "reward": 3000, "rewardType": "diamonds" }
  ],
  "rules": "Standard tournament rules apply",
  "startDate": "2024-12-10T00:00:00Z",
  "endDate": "2024-12-17T00:00:00Z"
}
```

### Register for Tournament
**POST** `/tournaments/register`

Headers: `Authorization: Bearer <token>`

Request:
```json
{
  "tournamentId": "507f1f77bcf86cd799439011"
}
```

Response:
```json
{
  "message": "Successfully registered for tournament",
  "registration": {
    "_id": "507f1f77bcf86cd799439012",
    "tournamentId": "507f1f77bcf86cd799439011",
    "userId": "507f1f77bcf86cd799439013",
    "status": "registered",
    "score": 0,
    "registeredAt": "2024-12-02T10:30:00Z"
  },
  "userDiamonds": 450
}
```

### Get My Tournaments
**GET** `/tournaments/my-tournaments?page=1&limit=10`

Headers: `Authorization: Bearer <token>`

Response:
```json
{
  "tournaments": [
    {
      "_id": "507f1f77bcf86cd799439012",
      "tournamentId": {
        "_id": "507f1f77bcf86cd799439011",
        "name": "Grand Championship"
      },
      "status": "active",
      "score": 1500,
      "rank": 5,
      "prize": 0,
      "registeredAt": "2024-12-02T10:30:00Z"
    }
  ],
  "total": 3,
  "currentPage": 1,
  "totalPages": 1
}
```

### Get Tournament Leaderboard
**GET** `/tournaments/:id/leaderboard?limit=50`

Response:
```json
[
  {
    "_id": "507f1f77bcf86cd799439012",
    "tournamentId": "507f1f77bcf86cd799439011",
    "userId": {
      "_id": "507f1f77bcf86cd799439013",
      "username": "player1"
    },
    "score": 5000,
    "rank": 1,
    "prize": 5000,
    "status": "active"
  }
]
```

### Withdraw from Tournament
**DELETE** `/tournaments/:id/withdraw`

Headers: `Authorization: Bearer <token>`

Response:
```json
{
  "message": "Successfully withdrew from tournament"
}
```

### Create Tournament (Admin)
**POST** `/tournaments`

Headers: `Authorization: Bearer <admin-token>`

Request:
```json
{
  "name": "New Championship",
  "description": "New tournament",
  "type": "leaderboard",
  "maxParticipants": 100,
  "entryFee": 50,
  "totalPrizePool": 10000,
  "startDate": "2024-12-10T00:00:00Z",
  "endDate": "2024-12-17T00:00:00Z",
  "prizes": [
    { "position": 1, "reward": 5000 }
  ],
  "rules": "Tournament rules",
  "status": "draft"
}
```

### Update Tournament (Admin)
**PUT** `/tournaments/:id`

Headers: `Authorization: Bearer <admin-token>`

### Delete Tournament (Admin)
**DELETE** `/tournaments/:id`

Headers: `Authorization: Bearer <admin-token>`

---

## Admin Endpoints

All admin endpoints require admin role.

### Get Dashboard Stats
**GET** `/admin/dashboard/stats`

Headers: `Authorization: Bearer <admin-token>`

Response:
```json
{
  "users": {
    "total": 150,
    "admins": 2,
    "regular": 148
  },
  "tournaments": {
    "total": 12,
    "active": 3
  },
  "diamonds": {
    "spent": 5000.50,
    "issued": 50000
  },
  "recentTransactions": [...]
}
```

### Get All Users
**GET** `/admin/users?page=1&limit=20&search=john&role=user`

Headers: `Authorization: Bearer <admin-token>`

Response:
```json
{
  "users": [...],
  "total": 45,
  "currentPage": 1,
  "totalPages": 3
}
```

### Get User Details
**GET** `/admin/users/:userId`

Headers: `Authorization: Bearer <admin-token>`

Response:
```json
{
  "user": { /* user object */ },
  "transactions": [...],
  "tournaments": [...]
}
```

### Block User
**PUT** `/admin/users/:userId/block`

Headers: `Authorization: Bearer <admin-token>`

Response:
```json
{
  "message": "User blocked successfully",
  "user": { /* updated user */ }
}
```

### Unblock User
**PUT** `/admin/users/:userId/unblock`

Headers: `Authorization: Bearer <admin-token>`

### Adjust User Diamonds
**PUT** `/admin/users/:userId/diamonds`

Headers: `Authorization: Bearer <admin-token>`

Request:
```json
{
  "amount": 100,
  "reason": "Compensation for bug"
}
```

Response:
```json
{
  "message": "Diamonds adjusted successfully",
  "oldDiamonds": 500,
  "newDiamonds": 600,
  "adjustment": 100
}
```

### Get All Transactions
**GET** `/admin/transactions?page=1&limit=20&status=completed&type=purchase`

Headers: `Authorization: Bearer <admin-token>`

Response:
```json
{
  "transactions": [...],
  "total": 250,
  "currentPage": 1,
  "totalPages": 13
}
```

---

## Error Responses

### 400 Bad Request
```json
{
  "message": "Validation error",
  "errors": ["Email already exists"]
}
```

### 401 Unauthorized
```json
{
  "message": "No token provided"
}
```

### 403 Forbidden
```json
{
  "message": "Only admins can access this resource"
}
```

### 404 Not Found
```json
{
  "message": "Tournament not found"
}
```

### 500 Internal Server Error
```json
{
  "message": "Internal Server Error"
}
```

---

## Rate Limiting
Currently no rate limiting is applied. In production, implement:
- 100 requests per 15 minutes per IP
- 1000 requests per hour for authenticated users

---

## Status Codes
- `200`: Success
- `201`: Created
- `400`: Bad Request
- `401`: Unauthorized
- `403`: Forbidden
- `404`: Not Found
- `500`: Server Error

---

**Last Updated**: December 2024
