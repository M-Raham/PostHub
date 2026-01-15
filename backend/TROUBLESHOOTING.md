# Troubleshooting Guide

## Rails Server Restart Issue on Windows

If you see an error like:
```
No such file or directory - bin/rails (Errno::ENOENT)
```

This is a known issue with Puma's restart mechanism on Windows. The fix has been applied by disabling the `tmp_restart` plugin in `config/puma.rb`.

### Manual Server Start

If the server doesn't start automatically, run:

```bash
cd backend
rails server -p 3001
```

### Alternative: Use Rails.bat

On Windows, you can also use:
```bash
cd backend
bin\rails.bat server -p 3001
```

## Common Issues

### Port Already in Use

If you get "Address already in use":
```bash
# Find process using port 3001
netstat -ano | findstr :3001

# Kill the process (replace PID with actual process ID)
taskkill /PID <PID> /F
```

### Database Connection Errors

1. Verify PostgreSQL is running:
   ```bash
   # Check PostgreSQL service
   Get-Service postgresql*
   ```

2. Check your `.env` file has correct credentials

3. Test connection:
   ```bash
   cd backend
   rails db:version
   ```

### Frontend Can't Connect to Backend

1. Verify backend is running on port 3001
2. Check `frontend/.env.local` has:
   ```
   NEXT_PUBLIC_API_URL=http://localhost:3001/api
   ```
3. Restart frontend after changing `.env.local`
