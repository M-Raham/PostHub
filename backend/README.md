# PostHub Backend API

Ruby on Rails 7 API-only application for PostHub.

## Prerequisites

- Ruby 3.2+
- PostgreSQL 12+
- Bundler

## Setup

1. **Install dependencies:**
   ```bash
   bundle install
   ```

2. **Set up environment variables:**
   
   Create a `.env` file in the backend directory with the following:
   ```env
   # Database Configuration
   DB_NAME=backend_development
   DB_USERNAME=postgres
   DB_PASSWORD=your_postgres_password
   DB_HOST=localhost
   DB_PORT=5432
   
   # JWT Secret Key (generate a secure random string, min 32 characters)
   JWT_SECRET_KEY=your-secret-key-change-in-production-min-32-characters
   
   # Frontend URL for CORS
   FRONTEND_URL=http://localhost:3000
   ```
   
   **Important:** Replace `your_postgres_password` with your actual PostgreSQL password.

3. **Make sure PostgreSQL is running:**
   - Check Windows Services (services.msc) and ensure PostgreSQL service is running
   - Or start it manually if needed

4. **Create and set up the database:**
   ```bash
   rails db:create
   rails db:migrate
   ```
   
   **Note:** If you get authentication errors, check your `.env` file and ensure PostgreSQL is configured correctly. See `SETUP.md` for detailed troubleshooting.

4. **Start the Rails server:**
   ```bash
   rails server -p 3001
   ```

The API will be available at `http://localhost:3001`

## Environment Variables

See `.env.example` for all required environment variables.

### Required Variables:
- `DATABASE_URL` - PostgreSQL connection string
- `JWT_SECRET_KEY` - Secret key for JWT token encoding (min 32 characters)
- `FRONTEND_URL` - Frontend URL for CORS configuration

### Email Configuration (Production):
- `SMTP_ADDRESS` - SMTP server address
- `SMTP_PORT` - SMTP port (usually 587)
- `SMTP_DOMAIN` - Your domain
- `SMTP_USERNAME` - SMTP username/email
- `SMTP_PASSWORD` - SMTP password or app password
- `SMTP_FROM_EMAIL` - From email address

## Development Email Testing

In development, emails are previewed using `letter_opener_web`. After starting the server, visit:
- `http://localhost:3001/letter_opener` to view sent emails

## API Endpoints

### Authentication

- `POST /api/auth/register` - Register a new user
- `POST /api/auth/verify-otp` - Verify OTP code
- `POST /api/auth/resend-otp` - Resend OTP code
- `POST /api/auth/login` - Login user
- `GET /api/auth/me` - Get current user (requires authentication)

### Posts

- `GET /api/posts` - List all posts (requires authentication & email verification)
- `GET /api/posts/:id` - Get a post (requires authentication & email verification)
- `POST /api/posts` - Create a post (admin only, requires authentication & email verification)
- `PUT /api/posts/:id` - Update a post (admin/manager, requires authentication & email verification)
- `DELETE /api/posts/:id` - Delete a post (admin only, requires authentication & email verification)

## User Roles

- `admin` (0) - Full access to all operations
- `manager` (1) - Can edit posts
- `user` (2) - Read-only access

## Authentication

The API uses JWT (JSON Web Tokens) for authentication. Include the token in the Authorization header:

```
Authorization: Bearer <your-token>
```

## Email Verification

Users must verify their email address using OTP (One-Time Password) before they can:
- Login to the application
- Access protected resources

OTP codes expire after 10 minutes. Users can resend OTP up to 3 times per hour.

## Security Features

- Password hashing using bcrypt
- JWT token-based authentication
- Email verification with OTP
- Rate limiting for OTP resend (3 attempts per hour)
- Role-based authorization
- CORS configuration
