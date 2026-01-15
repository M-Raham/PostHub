# PostHub Frontend

Next.js 14+ frontend application for PostHub.

## Prerequisites

- Node.js 18+
- npm or yarn

## Setup

1. **Install dependencies:**
   ```bash
   npm install
   ```

2. **Set up environment variables:**
   ```bash
   cp .env.local.example .env.local
   ```
   Edit `.env.local` with your API URL.

3. **Run the development server:**
   ```bash
   npm run dev
   ```

The application will be available at `http://localhost:3000`

## Environment Variables

- `NEXT_PUBLIC_API_URL` - Backend API URL (default: `http://localhost:3001/api`)

## Features

- **Authentication:**
  - User registration with role selection
  - OTP email verification
  - Login with email and password
  - Protected routes

- **Dashboard:**
  - View all posts
  - Create posts (admin only)
  - Edit posts (admin and manager)
  - Delete posts (admin only)
  - Role-based UI rendering

- **UI Components:**
  - Built with shadcn/ui
  - Responsive design
  - Toast notifications with Sonner
  - Form validation with react-hook-form and zod

## Project Structure

```
app/
  ├── dashboard/          # Dashboard pages
  │   ├── posts/          # Post management pages
  │   └── layout.tsx      # Dashboard layout with sidebar
  ├── login/              # Login page
  ├── register/           # Registration page
  ├── verify-otp/         # OTP verification page
  └── layout.tsx          # Root layout

components/
  ├── dashboard/          # Dashboard components
  │   └── sidebar.tsx     # Sidebar navigation
  └── ui/                 # shadcn/ui components

lib/
  ├── api.ts              # Axios instance configuration
  ├── api-services.ts     # API service functions
  └── store/              # Zustand stores
      └── auth-store.ts   # Authentication state
```

## Authentication Flow

1. User registers → OTP sent to email
2. User verifies OTP → JWT token received
3. Token stored in localStorage
4. Token included in API requests
5. Protected routes check authentication

## Role-Based Access

- **Admin:** Full access (create, edit, delete posts)
- **Manager:** Can edit posts
- **User:** Read-only access
