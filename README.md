# PostHub - Full-Stack Post Management Application

A complete full-stack application for managing posts with role-based access control and email verification.

## Tech Stack

### Backend
- **Ruby on Rails 7** - API-only application
- **PostgreSQL** - Database
- **JWT** - Authentication
- **Action Mailer** - Email delivery
- **bcrypt** - Password hashing

### Frontend
- **Next.js 14+** - React framework with App Router
- **TypeScript** - Type safety
- **Tailwind CSS** - Styling
- **shadcn/ui** - UI components
- **Zustand** - State management
- **React Hook Form + Zod** - Form handling and validation
- **Sonner** - Toast notifications
- **Axios** - HTTP client

## Features

- ✅ User registration with role selection (admin, manager, user)
- ✅ Email verification with OTP (One-Time Password)
- ✅ JWT-based authentication
- ✅ Role-based authorization
- ✅ Post management (CRUD operations)
- ✅ Protected routes
- ✅ Responsive design
- ✅ Toast notifications
- ✅ Form validation

## Project Structure

```
PostHub/
├── backend/          # Rails API application
│   ├── app/
│   │   ├── controllers/
│   │   ├── models/
│   │   ├── mailers/
│   │   └── views/
│   ├── config/
│   └── db/
└── frontend/         # Next.js application
    ├── app/
    ├── components/
    └── lib/
```

## Quick Start

### Prerequisites

- Ruby 3.2+
- PostgreSQL 12+
- Node.js 18+
- npm or yarn

### Backend Setup

1. **Navigate to backend directory:**
   ```bash
   cd backend
   ```

2. **Install dependencies:**
   ```bash
   bundle install
   ```

3. **Set up environment variables:**
   ```bash
   cp .env.example .env
   ```
   Edit `.env` with your configuration:
   - `DATABASE_URL` - PostgreSQL connection string
   - `JWT_SECRET_KEY` - Secret key for JWT (min 32 characters)
   - `FRONTEND_URL` - Frontend URL for CORS (default: http://localhost:3000)
   - SMTP settings for production

4. **Create and migrate database:**
   ```bash
   rails db:create
   rails db:migrate
   ```

5. **Start the Rails server:**
   ```bash
   rails server -p 3001
   ```

The API will be available at `http://localhost:3001`

**Development Email Preview:**
- Visit `http://localhost:3001/letter_opener` to view sent emails

### Frontend Setup

1. **Navigate to frontend directory:**
   ```bash
   cd frontend
   ```

2. **Install dependencies:**
   ```bash
   npm install
   ```

3. **Set up environment variables:**
   ```bash
   cp .env.local.example .env.local
   ```
   Edit `.env.local`:
   - `NEXT_PUBLIC_API_URL` - Backend API URL (default: http://localhost:3001/api)

4. **Start the development server:**
   ```bash
   npm run dev
   ```

The application will be available at `http://localhost:3000`

## API Endpoints

### Authentication

- `POST /api/auth/register` - Register a new user
- `POST /api/auth/verify-otp` - Verify OTP code
- `POST /api/auth/resend-otp` - Resend OTP code
- `POST /api/auth/login` - Login user
- `GET /api/auth/me` - Get current user

### Posts

- `GET /api/posts` - List all posts
- `GET /api/posts/:id` - Get a post
- `POST /api/posts` - Create a post (admin only)
- `PUT /api/posts/:id` - Update a post (admin/manager)
- `DELETE /api/posts/:id` - Delete a post (admin only)

## User Roles

- **Admin (0):** Full access to all operations
- **Manager (1):** Can edit posts
- **User (2):** Read-only access

## Authentication Flow

1. User registers with email, password, name, and role
2. OTP code is sent to user's email
3. User verifies OTP code
4. JWT token is issued upon successful verification
5. Token is stored in localStorage
6. Token is included in Authorization header for API requests

## Email Configuration

### Development

Emails are previewed using `letter_opener_web`. No SMTP configuration needed.

### Production

Configure SMTP settings in `.env`:

```env
SMTP_ADDRESS=smtp.gmail.com
SMTP_PORT=587
SMTP_DOMAIN=yourdomain.com
SMTP_USERNAME=your-email@gmail.com
SMTP_PASSWORD=your-app-password
SMTP_FROM_EMAIL=noreply@posthub.com
```

**Gmail Setup:**
1. Enable 2-factor authentication
2. Generate an app password
3. Use the app password as `SMTP_PASSWORD`

**SendGrid/Mailgun:**
- Use their SMTP settings
- Use API key as password

## Security Features

- Password hashing with bcrypt
- JWT token-based authentication
- Email verification with OTP
- Rate limiting for OTP resend (3 attempts per hour)
- Role-based authorization
- CORS configuration
- Input validation

## Development

### Running Both Servers

**Terminal 1 (Backend):**
```bash
cd backend
rails server -p 3001
```

**Terminal 2 (Frontend):**
```bash
cd frontend
npm run dev
```

### Database Migrations

```bash
cd backend
rails db:migrate
```

### Creating a New Migration

```bash
cd backend
rails generate migration MigrationName
```

## Testing

### Backend

```bash
cd backend
rails test
```

### Frontend

```bash
cd frontend
npm run lint
```

## Deployment

### Backend

1. Set production environment variables
2. Configure PostgreSQL database
3. Set up SMTP for email delivery
4. Deploy using your preferred platform (Heroku, Railway, Render, etc.)

### Frontend

1. Set `NEXT_PUBLIC_API_URL` to production API URL
2. Build the application:
   ```bash
   npm run build
   ```
3. Deploy to Vercel, Netlify, or your preferred platform

## Troubleshooting

### Backend Issues

- **Database connection error:** Check `DATABASE_URL` in `.env`
- **JWT errors:** Ensure `JWT_SECRET_KEY` is set and at least 32 characters
- **Email not sending:** Check SMTP configuration or use letter_opener_web for development

### Frontend Issues

- **API connection error:** Verify `NEXT_PUBLIC_API_URL` in `.env.local`
- **CORS errors:** Ensure `FRONTEND_URL` in backend `.env` matches frontend URL
- **Authentication errors:** Clear localStorage and try logging in again

## License

MIT

## Contributing

Contributions are welcome! Please feel free to submit a Pull Request.
