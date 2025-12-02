# Diamond Tournament Platform

A comprehensive professional full-stack application for managing diamond top-ups and competitive tournaments with a complete admin panel.

## Features

### User Features
- 💎 **Diamond Top-up System**
  - Browse diamond packages
  - Purchase with multiple payment methods
  - Transaction history and balance tracking
  - Bonus diamond offers

- 🏆 **Tournament Management**
  - Browse and search tournaments
  - Register for tournaments
  - Real-time leaderboards
  - Prize distribution
  - Multiple tournament types (elimination, round-robin, leaderboard)

- 👤 **User Profile**
  - Account management
  - Profile customization
  - Transaction history
  - Diamond balance tracking

### Admin Features
- 📊 **Dashboard**
  - Real-time statistics
  - User and tournament metrics
  - Revenue tracking
  - Recent transactions

- 👥 **User Management**
  - View all users
  - Block/unblock users
  - Adjust user diamonds
  - Monitor user activity
  - Advanced search and filtering

- 💎 **Diamond Package Management**
  - Create/edit/delete packages
  - Set pricing and bonuses
  - Activate/deactivate packages
  - Display order management

- 🏆 **Tournament Management**
  - Create and manage tournaments
  - Set tournament parameters
  - Monitor registrations
  - Manage prizes and rewards
  - Update tournament status

- 💳 **Transaction Management**
  - View all transactions
  - Filter by status and type
  - Monitor revenue
  - Track diamond distribution

## Tech Stack

### Backend
- **Node.js** - Runtime environment
- **Express.js** - Web framework
- **MongoDB** - NoSQL database
- **JWT** - Authentication
- **Stripe API** - Payment processing (integration ready)

### Frontend
- **React** - UI framework
- **Ant Design** - UI component library
- **React Router** - Navigation
- **Axios** - HTTP client
- **Recharts** - Data visualization

## Project Structure

```
diamond-tournament-app/
├── backend/
│   ├── models/
│   │   ├── User.js
│   │   ├── DiamondPackage.js
│   │   ├── Transaction.js
│   │   ├── Tournament.js
│   │   └── TournamentRegistration.js
│   ├── controllers/
│   │   ├── authController.js
│   │   ├── diamondController.js
│   │   ├── tournamentController.js
│   │   └── adminController.js
│   ├── routes/
│   │   ├── auth.js
│   │   ├── diamonds.js
│   │   ├── tournaments.js
│   │   └── admin.js
│   ├── middleware/
│   │   ├── auth.js
│   │   └── errorHandler.js
│   ├── server.js
│   ├── package.json
│   └── .env.example
│
└── frontend/
    ├── public/
    │   └── index.html
    ├── src/
    │   ├── components/
    │   │   └── Navbar.js
    │   ├── pages/
    │   │   ├── LoginPage.js
    │   │   ├── RegisterPage.js
    │   │   ├── DashboardPage.js
    │   │   ├── DiamondTopupPage.js
    │   │   ├── TournamentListPage.js
    │   │   ├── TournamentDetailPage.js
    │   │   └── MyTournamentsPage.js
    │   ├── admin/
    │   │   ├── AdminDashboard.js
    │   │   └── pages/
    │   │       ├── AdminDashboardPage.js
    │   │       ├── UsersManagementPage.js
    │   │       ├── DiamondManagementPage.js
    │   │       ├── TournamentManagementPage.js
    │   │       └── TransactionsPage.js
    │   ├── utils/
    │   │   ├── api.js
    │   │   └── helpers.js
    │   ├── App.js
    │   ├── index.js
    │   └── index.css
    ├── package.json
    └── .env.example
```

## Installation & Setup

### Prerequisites
- Node.js (v14 or higher)
- MongoDB (local or cloud instance)
- npm or yarn

### Backend Setup

1. Navigate to backend directory:
```bash
cd diamond-tournament-app/backend
```

2. Install dependencies:
```bash
npm install
```

3. Create `.env` file:
```bash
cp .env.example .env
```

4. Update `.env` with your configuration:
```
PORT=5000
MONGODB_URI=mongodb://localhost:27017/diamond-tournament
JWT_SECRET=your_secret_key_here
STRIPE_SECRET_KEY=your_stripe_key
STRIPE_PUBLISHABLE_KEY=your_stripe_public_key
NODE_ENV=development
```

5. Start the server:
```bash
npm run dev
```

Server will run at `http://localhost:5000`

### Frontend Setup

1. Navigate to frontend directory:
```bash
cd diamond-tournament-app/frontend
```

2. Install dependencies:
```bash
npm install
```

3. Create `.env` file:
```bash
cp .env.example .env
```

4. Update `.env`:
```
REACT_APP_API_URL=http://localhost:5000/api
```

5. Start the development server:
```bash
npm start
```

Application will open at `http://localhost:3000`

## API Endpoints

### Authentication
- `POST /api/auth/register` - Register new user
- `POST /api/auth/login` - Login user
- `GET /api/auth/profile` - Get user profile
- `PUT /api/auth/profile` - Update user profile

### Diamonds
- `GET /api/diamonds/packages` - Get all diamond packages
- `POST /api/diamonds/purchase` - Purchase diamonds
- `GET /api/diamonds/transactions` - Get transaction history
- `GET /api/diamonds/balance` - Get user balance
- `POST /api/diamonds/packages` - Create package (admin)
- `PUT /api/diamonds/packages/:id` - Update package (admin)
- `DELETE /api/diamonds/packages/:id` - Delete package (admin)

### Tournaments
- `GET /api/tournaments` - Get all tournaments
- `GET /api/tournaments/:id` - Get tournament details
- `POST /api/tournaments` - Create tournament (admin)
- `PUT /api/tournaments/:id` - Update tournament (admin)
- `DELETE /api/tournaments/:id` - Delete tournament (admin)
- `POST /api/tournaments/register` - Register for tournament
- `GET /api/tournaments/my-tournaments` - Get user's tournaments
- `GET /api/tournaments/:id/leaderboard` - Get tournament leaderboard
- `DELETE /api/tournaments/:id/withdraw` - Withdraw from tournament

### Admin
- `GET /api/admin/dashboard/stats` - Get dashboard statistics
- `GET /api/admin/users` - Get all users
- `GET /api/admin/users/:userId` - Get user details
- `PUT /api/admin/users/:userId/block` - Block user
- `PUT /api/admin/users/:userId/unblock` - Unblock user
- `PUT /api/admin/users/:userId/diamonds` - Adjust user diamonds
- `GET /api/admin/transactions` - Get all transactions

## Default Admin Account

To create an admin account, first register a user then update their role in MongoDB:

```javascript
db.users.updateOne(
  { email: "admin@example.com" },
  { $set: { role: "admin" } }
)
```

## Features in Detail

### Diamond Top-up System
- Multiple package options with bonus diamonds
- Secure payment processing (Stripe integration ready)
- Instant diamond delivery
- Complete transaction history
- Refund support

### Tournament System
- Create tournaments with custom rules
- Support for 3 tournament types
- Registration management
- Real-time leaderboard updates
- Prize pool management
- Automatic reward distribution

### Admin Control Panel
- Comprehensive dashboard with key metrics
- User management with blocking capabilities
- Diamond package customization
- Tournament creation and monitoring
- Transaction tracking and auditing
- Advanced filtering and search

## Security Features

- JWT-based authentication
- Password hashing with bcryptjs
- Role-based access control
- Input validation
- Error handling middleware
- Rate limiting ready (can be added)

## Payment Integration

The system is prepared for Stripe integration. To enable:

1. Add your Stripe keys to `.env`
2. Uncomment Stripe code in `diamondController.js`
3. Implement webhook handlers for payment confirmation

## Future Enhancements

- [ ] Real-time notifications with Socket.io
- [ ] Email notifications
- [ ] Two-factor authentication
- [ ] Advanced analytics dashboard
- [ ] Referral system
- [ ] Leaderboard rankings
- [ ] Achievement badges
- [ ] Mobile app
- [ ] Chat/messaging system
- [ ] Multi-language support

## Troubleshooting

### MongoDB Connection Error
- Ensure MongoDB is running
- Check connection string in `.env`
- Verify network access if using MongoDB Atlas

### Frontend Cannot Connect to Backend
- Check if backend is running on port 5000
- Verify `REACT_APP_API_URL` in frontend `.env`
- Check CORS settings in backend

### Authentication Issues
- Ensure JWT_SECRET is set in `.env`
- Clear browser local storage and login again
- Check token expiration (set to 30 days)

## License

MIT License - feel free to use this project for commercial or personal use.

## Support

For issues and questions, please refer to the documentation or create an issue in the repository.

---

**Created**: December 2025  
**Version**: 1.0.0
