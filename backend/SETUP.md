# Database Setup Guide

## PostgreSQL Setup

### Step 1: Install PostgreSQL (if not already installed)

Download and install PostgreSQL from: https://www.postgresql.org/download/windows/

### Step 2: Configure Database Connection

Create a `.env` file in the `backend` directory (or update existing one) with your PostgreSQL credentials:

```env
# Database Configuration
DB_NAME=backend_development
DB_USERNAME=postgres
DB_PASSWORD=your_postgres_password
DB_HOST=localhost
DB_PORT=5432

# JWT Secret Key (generate a secure random string)
JWT_SECRET_KEY=your-secret-key-min-32-characters-long-change-this

# Frontend URL for CORS
FRONTEND_URL=http://localhost:3000
```

### Step 3: Create Database

After configuring your `.env` file, run:

```bash
cd backend
rails db:create
rails db:migrate
```

### Alternative: Using DATABASE_URL

You can also use a connection string format:

```env
DATABASE_URL=postgresql://username:password@localhost:5432/backend_development
```

### Troubleshooting

**If you get "password authentication failed":**
1. Check your PostgreSQL password
2. Make sure PostgreSQL service is running
3. Verify username and password in `.env`

**If PostgreSQL is not running:**
- Windows: Check Services (services.msc) and start "postgresql" service
- Or run: `pg_ctl -D "C:\Program Files\PostgreSQL\15\data" start` (adjust path to your installation)

**To reset PostgreSQL password:**
1. Open Command Prompt as Administrator
2. Navigate to PostgreSQL bin directory: `cd "C:\Program Files\PostgreSQL\15\bin"`
3. Run: `psql -U postgres`
4. In psql, run: `ALTER USER postgres PASSWORD 'newpassword';`

### Quick Test

Test your connection:
```bash
cd backend
rails db:version
```

If successful, you'll see the current database version or "database does not exist" (which is fine, we'll create it next).
