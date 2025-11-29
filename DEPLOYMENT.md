# Deployment Guide

This guide will help you deploy the Employee Management POC to production.

## Quick Deployment Options

### Option 1: Railway (Recommended - Easiest)

Railway provides free PostgreSQL and can host both backend and frontend.

#### Backend Deployment (Railway)

1. Go to [railway.app](https://railway.app) and sign up
2. Click "New Project" → "Deploy from GitHub repo"
3. Connect your GitHub repository
4. Select the `backend` folder as the root
5. Add environment variables:
   - `DATABASE_URL` - Railway will auto-create PostgreSQL, use the provided URL
   - `JWT_SECRET` - Generate a random string (e.g., `openssl rand -hex 32`)
   - `PORT` - Railway sets this automatically
   - `NODE_ENV` - Set to `production`
6. After deployment, run the seed command:
   - Go to the service → Settings → Add Custom Command
   - Command: `npm run seed`
   - Run it once
7. Note your backend URL (e.g., `https://your-app.railway.app`)

#### Frontend Deployment (Vercel or Netlify)

**Vercel:**
1. Go to [vercel.com](https://vercel.com) and sign up
2. Click "New Project" → Import your GitHub repo
3. Set root directory to `frontend`
4. Add environment variable:
   - `VITE_GRAPHQL_URL` - Your Railway backend URL + `/graphql`
5. Deploy

**Netlify:**
1. Go to [netlify.com](https://netlify.com) and sign up
2. Click "New site from Git" → Connect repository
3. Set build command: `npm run build`
4. Set publish directory: `dist`
5. Add environment variable:
   - `VITE_GRAPHQL_URL` - Your Railway backend URL + `/graphql`
6. Deploy

### Option 2: Render

#### Backend (Render)

1. Go to [render.com](https://render.com) and sign up
2. Click "New" → "Web Service"
3. Connect your GitHub repo
4. Settings:
   - Name: `employee-backend`
   - Root Directory: `backend`
   - Environment: `Node`
   - Build Command: `npm install`
   - Start Command: `npm start`
5. Add PostgreSQL database:
   - Click "New" → "PostgreSQL"
   - Copy the Internal Database URL
6. Environment Variables:
   - `DATABASE_URL` - Use the PostgreSQL URL from step 5
   - `JWT_SECRET` - Random string
   - `NODE_ENV` - `production`
7. After deployment, run seed in the shell:
   ```bash
   npm run seed
   ```

#### Frontend (Render)

1. Click "New" → "Static Site"
2. Connect your GitHub repo
3. Settings:
   - Root Directory: `frontend`
   - Build Command: `npm run build`
   - Publish Directory: `dist`
4. Environment Variable:
   - `VITE_GRAPHQL_URL` - Your backend URL + `/graphql`

### Option 3: Heroku

#### Backend (Heroku)

1. Install Heroku CLI: `npm install -g heroku`
2. Login: `heroku login`
3. Create app: `heroku create your-app-name`
4. Add PostgreSQL: `heroku addons:create heroku-postgresql:hobby-dev`
5. Set environment variables:
   ```bash
   heroku config:set JWT_SECRET=your-secret-key
   heroku config:set NODE_ENV=production
   ```
6. Deploy:
   ```bash
   cd backend
   git subtree push --prefix backend heroku main
   ```
7. Seed database: `heroku run npm run seed`

#### Frontend (Heroku or Vercel/Netlify)

Use Vercel or Netlify as described in Option 1.

## Environment Variables

### Backend
- `DATABASE_URL` - PostgreSQL connection string
- `JWT_SECRET` - Secret key for JWT tokens
- `PORT` - Server port (usually auto-set by platform)
- `NODE_ENV` - `production` or `development`

### Frontend
- `VITE_GRAPHQL_URL` - Full URL to your GraphQL endpoint (e.g., `https://your-backend.railway.app/graphql`)

## Update Frontend Configuration

After deploying the backend, update `frontend/src/utils/apolloClient.js`:

```javascript
const httpLink = createHttpLink({
  uri: import.meta.env.VITE_GRAPHQL_URL || 'http://localhost:4000/graphql',
});
```

Or use the environment variable directly in your deployment platform.

## Database Setup

After deploying, you need to seed the database:

1. **Railway**: Use the service shell or add a one-time command
2. **Render**: Use the shell in the dashboard
3. **Heroku**: `heroku run npm run seed`

## Testing Deployment

1. Visit your frontend URL
2. Try logging in with:
   - Admin: `admin@example.com` / `admin123`
   - Employee: `employee@example.com` / `employee123`
3. Test the grid view, tile view, and detail view

## Troubleshooting

### CORS Issues
Make sure your backend allows your frontend domain in CORS settings.

### Database Connection
Verify `DATABASE_URL` is correctly set and the database is accessible.

### GraphQL Endpoint
Ensure the frontend points to the correct backend URL.

## Free Tier Limits

- **Railway**: $5 free credit monthly
- **Render**: Free tier with limitations
- **Vercel**: Free tier for frontend
- **Netlify**: Free tier for frontend
- **Heroku**: No longer has free tier

## Recommended Stack for Free Deployment

1. **Backend + Database**: Railway (includes free PostgreSQL)
2. **Frontend**: Vercel or Netlify (both free)

This combination gives you a fully functional deployed app at no cost!



