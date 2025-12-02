# Diamond Tournament Platform - Deployment Guide

## Production Deployment

### Backend Deployment on Heroku

1. **Install Heroku CLI**
```bash
npm install -g heroku
heroku login
```

2. **Create Heroku App**
```bash
cd backend
heroku create your-app-name
```

3. **Set Environment Variables**
```bash
heroku config:set JWT_SECRET=your_strong_secret_key
heroku config:set MONGODB_URI=your_mongodb_atlas_uri
heroku config:set STRIPE_SECRET_KEY=your_stripe_key
heroku config:set NODE_ENV=production
```

4. **Deploy**
```bash
git push heroku main
```

5. **View Logs**
```bash
heroku logs --tail
```

### Frontend Deployment on Vercel

1. **Install Vercel CLI**
```bash
npm install -g vercel
```

2. **Deploy**
```bash
cd frontend
vercel --prod
```

3. **Configure Environment**
During deployment, set:
```
REACT_APP_API_URL=https://your-backend-domain.com/api
```

### Alternative: Docker Deployment

1. **Create Backend Dockerfile**
```dockerfile
FROM node:16
WORKDIR /app
COPY backend /app
RUN npm install
EXPOSE 5000
CMD ["npm", "start"]
```

2. **Create Frontend Dockerfile**
```dockerfile
FROM node:16 as build
WORKDIR /app
COPY frontend /app
RUN npm install
RUN npm run build

FROM nginx
COPY --from=build /app/build /usr/share/nginx/html
COPY nginx.conf /etc/nginx/nginx.conf
EXPOSE 80
```

3. **Docker Compose**
```yaml
version: '3.8'
services:
  backend:
    build: ./backend
    ports:
      - "5000:5000"
    environment:
      MONGODB_URI: mongodb://mongo:27017/diamond-tournament
      JWT_SECRET: your_secret
    depends_on:
      - mongo

  frontend:
    build: ./frontend
    ports:
      - "80:80"
    depends_on:
      - backend

  mongo:
    image: mongo:5
    ports:
      - "27017:27017"
    volumes:
      - mongo_data:/data/db

volumes:
  mongo_data:
```

## Database Setup

### MongoDB Atlas (Cloud)

1. Go to https://www.mongodb.com/cloud/atlas
2. Create account and project
3. Create cluster
4. Get connection string
5. Add to `.env`:
```
MONGODB_URI=mongodb+srv://username:password@cluster.mongodb.net/diamond-tournament
```

### Enable Database Backups
```javascript
// Schedule daily backups
setInterval(() => {
  // Backup logic
}, 24 * 60 * 60 * 1000);
```

## SSL/HTTPS Setup

### Using Let's Encrypt with Nginx
```bash
sudo apt-get install certbot python3-certbot-nginx
sudo certbot certonly --nginx -d yourdomain.com
```

### Configure Nginx
```nginx
server {
    listen 443 ssl;
    ssl_certificate /etc/letsencrypt/live/yourdomain.com/fullchain.pem;
    ssl_certificate_key /etc/letsencrypt/live/yourdomain.com/privkey.pem;
    
    location / {
        proxy_pass http://localhost:5000;
    }
}
```

## Performance Optimization

### Backend
1. **Enable Compression**
```javascript
app.use(compression());
```

2. **Add Caching Headers**
```javascript
app.use((req, res, next) => {
  res.set('Cache-Control', 'public, max-age=300');
  next();
});
```

3. **Database Indexing**
```javascript
// Index frequently queried fields
db.users.createIndex({ email: 1 });
db.tournaments.createIndex({ status: 1, createdAt: -1 });
db.transactions.createIndex({ userId: 1, createdAt: -1 });
```

### Frontend
1. **Code Splitting**
```javascript
const AdminDashboard = React.lazy(() => import('./admin/AdminDashboard'));
```

2. **Image Optimization**
- Use WebP format
- Lazy load images
- Optimize bundle size

## Monitoring

### Backend Monitoring
```javascript
// Add to server.js
const prometheus = require('prom-client');

const httpRequestDuration = new prometheus.Histogram({
  name: 'http_request_duration_ms',
  help: 'Duration of HTTP requests in ms',
});
```

### Frontend Error Tracking
```javascript
// Add Sentry
import * as Sentry from "@sentry/react";

Sentry.init({
  dsn: "your-sentry-dsn",
  environment: "production"
});
```

## Email Configuration

### Using SendGrid
```javascript
const sgMail = require('@sendgrid/mail');
sgMail.setApiKey(process.env.SENDGRID_API_KEY);

const msg = {
  to: user.email,
  from: 'noreply@diamondtournament.com',
  subject: 'Welcome to Diamond Tournament',
  html: '<h1>Welcome!</h1>',
};

await sgMail.send(msg);
```

## API Rate Limiting

```javascript
const rateLimit = require('express-rate-limit');

const limiter = rateLimit({
  windowMs: 15 * 60 * 1000, // 15 minutes
  max: 100 // limit each IP to 100 requests per windowMs
});

app.use('/api/', limiter);
```

## Security Headers

```javascript
const helmet = require('helmet');
app.use(helmet());
```

## Regular Maintenance

1. **Database Maintenance**
   - Daily backups
   - Weekly optimization
   - Monthly archival

2. **Security Updates**
   - Monthly dependency updates
   - Security patch testing
   - Vulnerability scanning

3. **Performance Monitoring**
   - Daily performance checks
   - Weekly analytics review
   - Monthly optimization

## Scaling Strategies

### Horizontal Scaling
```javascript
// Use PM2 for process management
pm2 start server.js -i max
```

### Database Sharding
- Shard by userId for horizontal scaling
- Implement read replicas

### CDN Integration
```javascript
app.use(express.static('public', {
  maxAge: '1d',
  etag: false
}));
```

## Troubleshooting Deployment

### 502 Bad Gateway
- Check if backend is running
- Check backend logs
- Verify environment variables

### Database Connection Issues
- Verify MongoDB URI
- Check IP whitelist (MongoDB Atlas)
- Test connection string locally

### Frontend Not Loading
- Check build process
- Verify API URL
- Check CORS settings

## Rollback Procedure

### Heroku
```bash
heroku releases
heroku rollback v10
```

### Vercel
- Use deployment history
- Revert to previous deployment

---

**For support**: Contact your DevOps team or refer to provider documentation.
