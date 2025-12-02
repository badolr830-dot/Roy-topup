# Getting Started Guide

## Quick Start (5 minutes)

### 1. Start MongoDB
```bash
# If using local MongoDB
mongod
```

### 2. Start Backend Server
```bash
cd backend
cp .env.example .env
npm install
npm run dev
```

Expected output:
```
MongoDB connected
Server running on port 5000
```

### 3. Start Frontend Application
```bash
cd ../frontend
npm install
npm start
```

Browser will automatically open at `http://localhost:3000`

## Testing the Application

### Create Test Account
1. Click "Register"
2. Fill in username, email, and password
3. You'll be logged in automatically

### Test Diamond Top-up
1. Go to Diamonds section
2. View available packages
3. Click "Buy Now" to purchase (simulated, no real payment)
4. Check balance update
5. View transaction history

### Create a Tournament (Admin)
1. Login with admin account (or promote your account)
2. Go to Admin Panel → Tournaments
3. Click "Create Tournament"
4. Fill in details and save
5. Change status to "registration_open"

### Register for Tournament
1. Go to Tournaments
2. Find an open tournament
3. Click "View Details"
4. Click "Register Now"
5. Check your "My Tournaments"

## Database Models

### User
```javascript
{
  username: String,
  email: String,
  password: String (hashed),
  role: 'user' | 'admin',
  diamonds: Number,
  totalSpent: Number,
  profile: {
    avatar: String,
    firstName: String,
    lastName: String,
    phone: String,
    country: String
  },
  isVerified: Boolean,
  isBlocked: Boolean,
  lastLogin: Date,
  createdAt: Date,
  updatedAt: Date
}
```

### DiamondPackage
```javascript
{
  name: String,
  diamonds: Number,
  price: Number,
  bonus: Number,
  currency: String,
  description: String,
  isActive: Boolean,
  displayOrder: Number,
  icon: String,
  createdAt: Date,
  updatedAt: Date
}
```

### Tournament
```javascript
{
  name: String,
  description: String,
  type: 'single_elimination' | 'round_robin' | 'leaderboard',
  status: 'draft' | 'registration_open' | 'ongoing' | 'completed' | 'cancelled',
  entryFee: Number,
  maxParticipants: Number,
  registeredCount: Number,
  startDate: Date,
  endDate: Date,
  registrationStartDate: Date,
  registrationEndDate: Date,
  totalPrizePool: Number,
  prizes: Array,
  rules: String,
  image: String,
  category: String,
  createdBy: ObjectId,
  createdAt: Date,
  updatedAt: Date
}
```

### Transaction
```javascript
{
  userId: ObjectId,
  type: 'purchase' | 'refund' | 'tournament_prize' | 'admin_adjustment',
  amount: Number,
  diamonds: Number,
  packageId: ObjectId,
  paymentMethod: 'card' | 'stripe' | 'paypal' | 'wallet',
  status: 'pending' | 'completed' | 'failed' | 'cancelled',
  stripePaymentId: String,
  description: String,
  metadata: Object,
  createdAt: Date,
  updatedAt: Date
}
```

## Admin Features Walkthrough

### Dashboard
- Real-time stats on users, tournaments, and revenue
- Recent transaction feed
- Quick metrics overview

### User Management
- Search and filter users
- View detailed user statistics
- Block/unblock accounts
- Manually adjust diamond balance

### Diamond Management
- Create custom diamond packages
- Set pricing and bonuses
- Control package visibility
- Manage display order

### Tournament Management
- Full CRUD for tournaments
- Set entry fees and prize pools
- Define tournament rules
- Monitor registrations

### Transaction Management
- View all platform transactions
- Filter by status and type
- Track revenue
- Monitor diamond distribution

## Environment Configuration

### Backend (.env)
```
PORT=5000
MONGODB_URI=mongodb://localhost:27017/diamond-tournament
JWT_SECRET=your-super-secret-key
STRIPE_SECRET_KEY=sk_test_xxxxx
STRIPE_PUBLISHABLE_KEY=pk_test_xxxxx
NODE_ENV=development
```

### Frontend (.env)
```
REACT_APP_API_URL=http://localhost:5000/api
```

## API Authentication

All authenticated endpoints require:
```
Authorization: Bearer <token>
```

Token is automatically sent via Axios interceptor when stored in localStorage.

## Common Tasks

### Promote User to Admin
```javascript
// MongoDB command
db.users.updateOne(
  { _id: ObjectId("user_id") },
  { $set: { role: "admin" } }
)
```

### Reset User Diamonds
```javascript
db.users.updateOne(
  { _id: ObjectId("user_id") },
  { $set: { diamonds: 1000 } }
)
```

### Create Diamond Package via API
```bash
curl -X POST http://localhost:5000/api/diamonds/packages \
  -H "Authorization: Bearer <admin_token>" \
  -H "Content-Type: application/json" \
  -d '{
    "name": "Premium Pack",
    "diamonds": 1000,
    "price": 9.99,
    "bonus": 200,
    "description": "Best value pack"
  }'
```

## Performance Tips

1. **Pagination**: All list endpoints support pagination
2. **Filtering**: Use filters to reduce data transfer
3. **Caching**: Implement Redis for session caching
4. **Indexing**: Add MongoDB indexes for frequently queried fields
5. **CDN**: Serve static assets through CDN

## Security Checklist

- [ ] Change JWT_SECRET in production
- [ ] Use HTTPS in production
- [ ] Set secure MongoDB credentials
- [ ] Enable MongoDB authentication
- [ ] Add rate limiting
- [ ] Implement CSRF protection
- [ ] Add request logging
- [ ] Regular security audits

## Deployment

### Backend (Heroku)
```bash
cd backend
heroku create app-name
heroku config:set JWT_SECRET=xxxxx
git push heroku main
```

### Frontend (Vercel)
```bash
cd frontend
vercel --prod
```

---

**Need more help?** Check the main README.md for detailed documentation.
