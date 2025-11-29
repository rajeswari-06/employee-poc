# ✅ Deployment Checklist

Use this checklist to ensure everything is deployed correctly.

## Pre-Deployment

- [ ] Code is committed to Git
- [ ] Code is pushed to GitHub
- [ ] All files are in the repository
- [ ] No sensitive data in code (use environment variables)

## Backend Deployment (Railway)

- [ ] Created Railway account
- [ ] Created new project from GitHub
- [ ] Set root directory to `backend`
- [ ] Added PostgreSQL database
- [ ] Set `JWT_SECRET` environment variable
- [ ] Set `NODE_ENV=production`
- [ ] Deployment successful
- [ ] Backend URL is accessible
- [ ] Ran `npm run seed` command
- [ ] Database seeded successfully
- [ ] GraphQL Playground accessible at `/graphql`

## Frontend Deployment (Vercel)

- [ ] Created Vercel account
- [ ] Imported GitHub repository
- [ ] Set root directory to `frontend`
- [ ] Set `VITE_GRAPHQL_URL` environment variable
- [ ] Value points to backend GraphQL endpoint
- [ ] Deployment successful
- [ ] Frontend URL is accessible

## Testing

- [ ] Can access frontend URL
- [ ] Login page loads
- [ ] Can login with admin credentials
- [ ] Can login with employee credentials
- [ ] Grid view displays employees
- [ ] Tile view displays employees
- [ ] Can switch between grid and tile views
- [ ] Can view employee details
- [ ] Can navigate back from detail view
- [ ] Hamburger menu works
- [ ] Horizontal menu works
- [ ] Action buttons work (edit, flag, delete)
- [ ] Pagination works
- [ ] Sorting works

## Post-Deployment

- [ ] Saved backend URL
- [ ] Saved frontend URL
- [ ] Tested all features
- [ ] Documented URLs
- [ ] Shared with team/client

## Common Issues to Check

- [ ] Backend CORS allows frontend domain
- [ ] Environment variables are set correctly
- [ ] Database is seeded
- [ ] Backend is running
- [ ] Frontend can reach backend
- [ ] No console errors in browser
- [ ] No errors in deployment logs

---

**Status**: ⬜ Not Started | 🟡 In Progress | ✅ Complete



