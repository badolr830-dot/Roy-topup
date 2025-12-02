# 🧪 Testing Guide - Diamond Tournament Platform

## Pre-Testing Checklist

- [ ] MongoDB is running
- [ ] Backend dependencies installed (`npm install`)
- [ ] Frontend dependencies installed (`npm install`)
- [ ] `.env` files are configured
- [ ] No port conflicts (5000 for backend, 3000 for frontend)

---

## Testing Flows

### 1. Authentication Testing

#### Register New User
1. Navigate to `http://localhost:3000/register`
2. Fill in details:
   - Username: `testuser1`
   - Email: `testuser1@example.com`
   - Password: `password123`
   - Confirm Password: `password123`
3. Click "Register"
4. **Expected**: Redirected to dashboard, token stored

#### Login
1. Navigate to `http://localhost:3000/login`
2. Fill in:
   - Email: `testuser1@example.com`
   - Password: `password123`
3. Click "Login"
4. **Expected**: Redirected to dashboard

#### View Profile
1. From any page, click on user avatar in navbar
2. Click "Profile"
3. **Expected**: See user details

#### Update Profile
1. From profile page, fill in:
   - First Name: `John`
   - Last Name: `Doe`
   - Phone: `+1234567890`
   - Country: `USA`
2. Click "Update"
3. **Expected**: Success message, profile updated

---

### 2. Diamond System Testing

#### View Available Packages
1. Click "Diamonds" in navbar
2. **Expected**: See multiple diamond packages with:
   - Package name
   - Diamond count
   - Bonus diamonds
   - Price
   - Buy button

#### Purchase Diamonds
1. Click "Buy Now" on any package
2. Confirm purchase in modal
3. **Expected**:
   - Success message
   - Diamond balance increased
   - Transaction added to history
   - New balance shown

#### View Transaction History
1. Scroll down on Diamonds page
2. **Expected**: See table with:
   - Date
   - Type (Purchase)
   - Diamonds added
   - Status (Completed)

#### Check Diamond Balance
1. Click on diamond count in navbar
2. **Expected**: Current balance displayed

---

### 3. Tournament Testing

#### Browse Tournaments
1. Click "Tournaments" in navbar
2. **Expected**: See list of available tournaments

#### Search/Filter Tournaments
1. On Tournaments page:
   - Search by name
   - Filter by status (Registration Open, Ongoing, etc.)
   - Filter by category (Casual, Competitive)
2. **Expected**: Results update accordingly

#### View Tournament Details
1. Click "View Details" on any tournament
2. **Expected**: See:
   - Tournament name & description
   - Player count
   - Prize pool
   - Entry fee
   - Leaderboard
   - Register button

#### Register for Tournament
1. On tournament detail page, click "Register Now"
2. Confirm registration
3. **Expected**:
   - Success message
   - Diamond balance reduced (if entry fee)
   - Added to "My Tournaments"
   - Can't register twice

#### View My Tournaments
1. Click "My Tournaments" in navbar
2. **Expected**: See list of registered tournaments with:
   - Tournament name
   - Status
   - Score
   - Prize (if any)

#### View Leaderboard
1. On tournament detail page, scroll to leaderboard
2. **Expected**: See ranked players with:
   - Rank
   - Username
   - Score
   - Prize

---

### 4. Admin Panel Testing

#### Access Admin Panel
1. Create/login as admin account
2. Click user avatar → "Admin Panel"
3. **Expected**: Redirected to admin dashboard

#### Dashboard Statistics
1. On admin dashboard:
   - **Expected**: See cards showing:
     - Total Users
     - Admin Users
     - Total Tournaments
     - Active Tournaments
     - Total Spent (USD)
     - Diamonds Issued
   - **Expected**: See recent transactions table

#### User Management
1. Click "Users" in admin menu
2. **Expected**: See table with all users showing:
   - Username
   - Email
   - Role
   - Diamonds
   - Status
   - Joined date
   - Actions (View, Block/Unblock)

#### Search Users
1. In Users Management:
   - Search by username/email
   - Filter by role
2. **Expected**: Results update

#### View User Details
1. Click "View" on any user
2. **Expected**: Drawer opens showing:
   - Diamond balance
   - Total spent
   - Form to adjust diamonds

#### Block/Unblock User
1. In Users list, click "Block" on a user
2. Confirm action
3. **Expected**: User status changes to "BLOCKED"
4. Click "Unblock"
5. **Expected**: User status changes to "ACTIVE"

#### Adjust User Diamonds
1. Click "View" on a user
2. In the drawer, fill "Adjust Diamonds" form:
   - Amount: `100` (or negative like `-50`)
   - Reason: `Compensation for bug`
3. Click "Adjust Diamonds"
4. **Expected**: Diamonds updated, message shown

#### Diamond Management
1. Click "Diamonds" in admin menu
2. **Expected**: See all diamond packages in table

#### Create Diamond Package
1. Click "Add Package"
2. Fill form:
   - Package Name: `Test Pack`
   - Diamonds: `500`
   - Bonus: `100`
   - Price: `4.99`
   - Description: `Test package`
   - Active: Toggle ON
3. Click "OK"
4. **Expected**: Package appears in list

#### Edit Diamond Package
1. Click "Edit" on any package
2. Change values
3. Click "OK"
4. **Expected**: Changes saved

#### Delete Diamond Package
1. Click "Delete" on any package
2. Confirm deletion
3. **Expected**: Package removed from list

#### Tournament Management
1. Click "Tournaments" in admin menu
2. **Expected**: See all tournaments in table

#### Create Tournament
1. Click "Create Tournament"
2. Fill form:
   - Name: `Test Tournament`
   - Description: `Test tournament description`
   - Type: `Leaderboard`
   - Status: `draft`
   - Max Participants: `100`
   - Entry Fee: `50`
   - Prize Pool: `10000`
3. Click "OK"
4. **Expected**: Tournament added to list

#### Edit Tournament
1. Click "Edit" on any tournament
2. Change status to `registration_open`
3. Click "OK"
4. **Expected**: Status updated

#### Delete Tournament
1. Click "Delete" on any tournament
2. Confirm deletion
3. **Expected**: Tournament removed

#### Transaction Monitoring
1. Click "Transactions" in admin menu
2. **Expected**: See all transactions with:
   - Username
   - Type
   - Amount
   - Diamonds
   - Status
   - Date

#### Filter Transactions
1. Filter by Status (Completed, Pending, Failed)
2. Filter by Type (Purchase, Refund, etc.)
3. **Expected**: Results update

---

## Edge Cases to Test

### 1. Insufficient Diamonds
1. Create new account (0 diamonds)
2. Try to register for paid tournament
3. **Expected**: Error message "Insufficient diamonds"

### 2. Tournament Already Registered
1. Register for tournament
2. Try to register again
3. **Expected**: Error message "Already registered"

### 3. Tournament Full
1. Create tournament with maxParticipants: 1
2. Register user 1
3. Try to register user 2
4. **Expected**: Error "Tournament is full"

### 4. Invalid Login
1. Try login with wrong password
2. **Expected**: Error message "Invalid credentials"

### 5. Duplicate Email Registration
1. Register with email: `test@example.com`
2. Try to register again with same email
3. **Expected**: Error "Email already exists"

---

## Performance Testing

### Load Testing (Optional)
```bash
# Install Apache Bench
# Generate 100 requests
ab -n 100 -c 10 http://localhost:5000/api/tournaments

# Expected: Responses in < 500ms
```

### Database Testing
1. Create 50+ test users
2. Create 10+ tournaments
3. Create 200+ transactions
4. **Expected**: No slowdown

---

## Browser Compatibility Testing

Test on:
- [ ] Chrome (latest)
- [ ] Firefox (latest)
- [ ] Safari (latest)
- [ ] Edge (latest)
- [ ] Mobile (iOS Safari, Chrome Android)

**Expected**: All features work, responsive layout

---

## API Testing (Using Curl/Postman)

### Test Register Endpoint
```bash
curl -X POST http://localhost:5000/api/auth/register \
  -H "Content-Type: application/json" \
  -d '{
    "username": "testuser",
    "email": "test@example.com",
    "password": "password123"
  }'
```

### Test Login Endpoint
```bash
curl -X POST http://localhost:5000/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{
    "email": "test@example.com",
    "password": "password123"
  }'
```

### Test Protected Endpoint
```bash
curl -X GET http://localhost:5000/api/auth/profile \
  -H "Authorization: Bearer <token>"
```

### Test Get Tournaments
```bash
curl -X GET "http://localhost:5000/api/tournaments?status=registration_open&page=1&limit=10"
```

---

## Error Handling Testing

### 1. Invalid Token
1. Try API call with invalid token
2. **Expected**: 401 error

### 2. Missing Required Fields
1. Register without password
2. **Expected**: 400 error with validation message

### 3. Database Connection Error
1. Stop MongoDB
2. Try any API call
3. **Expected**: 500 error

---

## Security Testing

### 1. JWT Expiration
1. Set token expiration to 1 minute
2. Wait 2 minutes
3. Try API call
4. **Expected**: 401 error

### 2. CORS Testing
1. Make request from different origin
2. **Expected**: CORS headers in response

### 3. XSS Prevention
1. Try to input `<script>alert('xss')</script>`
2. **Expected**: HTML encoded safely

---

## Regression Testing Checklist

After any changes, verify:
- [ ] All 7 user pages work
- [ ] All 5 admin pages work
- [ ] All 26 API endpoints work
- [ ] Authentication works
- [ ] Diamond purchases work
- [ ] Tournament registration works
- [ ] Admin actions work
- [ ] Responsive design works
- [ ] No console errors
- [ ] No network errors

---

## Test Data Setup

### Quick Test Data Script
```javascript
// Run in MongoDB console

// Create test users
db.users.insertMany([
  {
    username: "testuser1",
    email: "test1@example.com",
    password: "$2a$10$...", // hashed
    role: "user",
    diamonds: 1000
  }
]);

// Create test packages
db.diamondpackages.insertMany([
  {
    name: "Starter",
    diamonds: 100,
    price: 4.99,
    bonus: 10,
    isActive: true,
    displayOrder: 1
  }
]);

// Create test tournament
db.tournaments.insertMany([
  {
    name: "Test Tournament",
    status: "registration_open",
    maxParticipants: 100,
    entryFee: 50,
    totalPrizePool: 10000
  }
]);
```

---

## Automated Testing (Optional)

### Jest for Backend
```bash
npm install --save-dev jest
npm test
```

### React Testing Library for Frontend
```bash
npm install --save-dev @testing-library/react
npm test
```

---

## Test Results Template

```
Date: ___________
Tester: ___________

Authentication: ✅ / ❌
Diamond System: ✅ / ❌
Tournament System: ✅ / ❌
Admin Panel: ✅ / ❌
API Endpoints: ✅ / ❌
Responsive Design: ✅ / ❌
Error Handling: ✅ / ❌
Security: ✅ / ❌

Issues Found:
1. ...
2. ...

Notes:
...
```

---

## Debugging Tips

### Backend Debugging
```javascript
// Add console logs
console.log('Received request:', req.body);

// Use debugger
node --inspect server.js
// Open chrome://inspect
```

### Frontend Debugging
1. Open DevTools (F12)
2. Check Console for errors
3. Check Network tab for API calls
4. Use React DevTools extension

### Database Debugging
```bash
# Connect to MongoDB
mongo

# Switch to database
use diamond-tournament

# Check collections
show collections

# Query data
db.users.find().pretty()
```

---

## Final Verification

- [ ] All pages load without errors
- [ ] All features work as expected
- [ ] No console errors
- [ ] No network errors (404, 500)
- [ ] Responsive on mobile
- [ ] Admin features restricted to admins
- [ ] Data persists on refresh
- [ ] Logout works correctly

---

**Testing Complete!** 🎉

If all tests pass, your application is ready for deployment.
