# ⚡ Auto Topup System - Quick Setup Guide

## 🚀 5-Minute Setup

### Step 1: Initialize Payment Methods
```bash
# Make this API call (use Postman or curl)
POST http://localhost:5000/api/topup/init-payment-methods

# Include admin auth header:
Authorization: Bearer <admin_jwt_token>

# Response: Payment methods created
```

### Step 2: Initialize AI Rules
```bash
# Make this API call
POST http://localhost:5000/api/topup/init-ai-rules

# Include admin auth header:
Authorization: Bearer <admin_jwt_token>

# Response: AI rules created
```

### Step 3: Access Auto Topup Page
```
http://localhost:3000/auto-topup
```

---

## 📋 Configuration Details

### Payment Methods Configured
```
✅ Bkash: 01712627336
✅ Nagad: 01917243974
```

### Diamond Conversion
```
Free Topup: Request any amount (min 10)
Paid Topup: 1 TK = 10 Diamonds
```

### Auto-Approval Rules
```
Free Topup < 100 diamonds → Auto-approved by AI
Free Topup > 100 diamonds → Requires admin approval
Paid Topup → Requires admin approval
```

---

## 🎯 User Features

### Free Topup
- Click "Free Topup" tab
- Enter diamonds (10-100 for instant approval)
- Submit request
- Diamonds appear immediately

### Paid Topup
- Click "Paid Topup" tab
- Select payment method
- Enter amount (in TK)
- Send money to provided number
- Enter transaction ID
- Submit request
- Wait for admin approval (30 minutes)

### View History
- Click "My Topups" tab
- See all requests and status
- Download receipts

---

## 👨‍💼 Admin Features

### Access Admin Panel
1. Login as `skspoka1`
2. Click avatar → Admin Panel
3. Click "Auto Topup" in navigation

### Monitor Topups
- **Dashboard**: See statistics
- **All Topups**: View all requests
- **Pending Review**: Quick approval interface

### Approve/Reject
- View pending requests
- Click "Approve" to credit diamonds
- Click "Reject" to decline

---

## 🔌 API Quick Reference

```bash
# Get payment methods (Public)
GET /api/topup/payment-methods

# Request free topup (User)
POST /api/topup/free-request
Body: { diamonds: 50 }

# Request paid topup (User)
POST /api/topup/paid-request
Body: {
  amount: 100,
  diamonds: 1000,
  paymentMethod: "bkash",
  phone: "01xxxxxxxxxx",
  transactionId: "XXXXXXXXXXXXX"
}

# Get my topups (User)
GET /api/topup/my-topups

# Get all topups (Admin)
GET /api/topup/all-topups

# Get pending topups (Admin)
GET /api/topup/pending-topups

# Get statistics (Admin)
GET /api/topup/stats

# Approve topup (Admin)
PUT /api/topup/approve/:topupId

# Reject topup (Admin)
PUT /api/topup/reject/:topupId
Body: { reason: "Invalid transaction ID" }
```

---

## ✅ Verification Checklist

- [ ] Backend running on port 5000
- [ ] Frontend running on port 3000
- [ ] MongoDB connected
- [ ] Logged in as admin (skspoka1)
- [ ] Initialized payment methods
- [ ] Initialized AI rules
- [ ] Can access /auto-topup page
- [ ] Can see payment methods in dropdown
- [ ] Can submit free topup request
- [ ] Can submit paid topup request
- [ ] Can see requests in admin panel

---

## 🐛 Quick Troubleshooting

### "Payment methods not showing"
```bash
POST http://localhost:5000/api/topup/init-payment-methods
```

### "Can't access auto-topup page"
- Check if logged in
- Verify token is valid
- Hard refresh browser (Ctrl+Shift+Del)

### "Admin can't see requests"
- Verify user role is 'admin'
- Check if admin JWT token is fresh
- Reload page

### "Diamonds not adding"
- Check if topup status is 'completed'
- Verify user account exists
- Check MongoDB connection

---

## 📞 Important Information

```
Admin Account: skspoka1 / skspokaadmin
Admin Email: roypapon103@gmail.com

Bkash: 01712627336
Nagad: 01917243974
```

---

## 🎮 Features Included

✅ Automatic AI processing
✅ Free topup system
✅ Paid topup with Bkash/Nagad
✅ Real-time verification
✅ Admin approval workflow
✅ Complete statistics
✅ Transaction history
✅ Fraud detection
✅ Mobile responsive
✅ Full audit trail

---

## 🔄 System Flow

```
User Requests Topup
        ↓
AI Verification (automatic)
        ↓
Free Topup?
    ↙       ↘
  YES       NO
   ↓        ↓
Auto-  Admin Review
Approve
   ↓        ↓
Credit  Approve?
         ↙      ↘
       YES      NO
        ↓        ↓
      Credit   Reject
```

---

## 📊 Monitoring

Access admin dashboard to see:
- Total topups processed
- Free vs Paid breakdown
- Pending requests
- Total revenue
- Total diamonds distributed
- Completion rates

---

## 🎯 Next Steps

1. **Start Application**
   ```bash
   cd backend && npm run dev
   cd frontend && npm start
   ```

2. **Initialize System**
   ```bash
   POST /api/topup/init-payment-methods
   POST /api/topup/init-ai-rules
   ```

3. **Test Features**
   - Create test account
   - Request free topup
   - Request paid topup
   - Approve in admin panel

4. **Monitor**
   - Check statistics
   - Review pending requests
   - Monitor fraud indicators

---

**Status**: ✅ READY TO USE
**Version**: 1.0.0
**Date**: December 2, 2025

---

**Your AI-powered topup system is ready!** 🚀
