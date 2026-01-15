# PostHub - Quick Start Guide

## ✅ Setup Complete!

Your PostHub application is now set up and ready to test.

## 🚀 Servers

The servers should be starting in separate PowerShell windows:

- **Backend API**: http://localhost:3001
- **Frontend App**: http://localhost:3000
- **Email Preview**: http://localhost:3001/letter_opener

## 👤 Default Users

Two default users have been created for testing:

### Admin User
- **Email**: admin@posthub.com
- **Password**: admin123
- **Role**: Admin (full access)

### Manager User
- **Email**: manager@posthub.com
- **Password**: manager123
- **Role**: Manager (can edit posts)

**Note**: These users are already email-verified, so you can login directly without OTP verification.

## 🧪 Testing the Application

### 1. Test with Default Users (Quick Test)

1. Open http://localhost:3000 in your browser
2. Click "Login"
3. Login with:
   - Email: `admin@posthub.com`
   - Password: `admin123`
4. You should be redirected to the dashboard
5. As admin, you can:
   - View all posts
   - Create new posts
   - Edit posts
   - Delete posts

### 2. Test Full Registration Flow

1. Go to http://localhost:3000/register
2. Register a new user with any email
3. Check http://localhost:3001/letter_opener for the OTP email
4. Enter the OTP code on the verification page
5. You'll be logged in automatically

### 3. Test Role-Based Access

- **Admin** (admin@posthub.com): Can create, edit, and delete posts
- **Manager** (manager@posthub.com): Can edit posts (but not create or delete)
- **User** (any new registration): Can only view posts

## 📝 API Endpoints

### Authentication
- `POST /api/auth/register` - Register new user
- `POST /api/auth/verify-otp` - Verify OTP code
- `POST /api/auth/resend-otp` - Resend OTP
- `POST /api/auth/login` - Login
- `GET /api/auth/me` - Get current user

### Posts
- `GET /api/posts` - List all posts
- `GET /api/posts/:id` - Get a post
- `POST /api/posts` - Create post (admin only)
- `PUT /api/posts/:id` - Update post (admin/manager)
- `DELETE /api/posts/:id` - Delete post (admin only)

## 🔧 Troubleshooting

### Backend not starting?
- Check if port 3001 is already in use
- Verify PostgreSQL is running
- Check `.env` file has correct database credentials

### Frontend not starting?
- Check if port 3000 is already in use
- Verify `.env.local` exists with `NEXT_PUBLIC_API_URL=http://localhost:3001/api`
- Run `npm install` if needed

### Database connection errors?
- Verify PostgreSQL service is running
- Check `.env` file has correct `DB_PASSWORD`
- Try: `rails db:create` and `rails db:migrate` again

### Can't see emails?
- Visit http://localhost:3001/letter_opener
- All development emails appear here automatically

## 🎉 You're All Set!

The application is ready for testing. Start by logging in with the default admin account and explore the features!
