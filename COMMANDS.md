# Common Commands Reference

## 🚀 Quick Start

### First Time Setup
```bash
# Option 1: Use setup script (automated)
./setup.sh              # Mac/Linux
setup.bat              # Windows

# Option 2: Manual setup
cd server && npm install && npm run prisma:migrate && npm run prisma:seed
cd client && npm install
```

---

## 🔧 Backend Commands (server/)

### Development
```bash
npm run dev                 # Start development server (port 5000)
npm run build              # Build for production (tsc)
npm start                  # Run built app
```

### Database
```bash
npm run prisma:migrate     # Run pending migrations
npm run prisma:seed        # Populate with demo data
npm run prisma:studio      # Open interactive DB browser
```

### Data Import
```bash
npm run import:excel:dry   # Preview what would be imported (NO changes)
npm run import:excel       # Actually import data from Excel workbook
```

---

## 🎨 Frontend Commands (client/)

### Development
```bash
npm run dev                # Start dev server (port 5173, auto-opens browser)
npm run build              # Build for production (to dist/)
npm run preview            # Preview production build locally
```

---

## 🌐 API Endpoints

### Running Locally
- **Base URL**: http://localhost:5000
- **Frontend**: http://localhost:5173

### Example Requests

#### Login
```bash
curl -X POST http://localhost:5000/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{"email":"admin@kanobikers.com","password":"admin123"}'
```

#### List Bikers
```bash
curl http://localhost:5000/api/bikers \
  -H "Authorization: Bearer YOUR_JWT_TOKEN"
```

#### Record a Sale
```bash
curl -X POST http://localhost:5000/api/sales \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer YOUR_JWT_TOKEN" \
  -d '{
    "date":"2024-07-03",
    "bikerId":"biker_id_here",
    "brandId":"brand_id_here",
    "quantity":150.5
  }'
```

#### Get Monthly Report
```bash
curl http://localhost:5000/api/reports/monthly?year=2024&month=7 \
  -H "Authorization: Bearer YOUR_JWT_TOKEN"
```

#### Download Monthly Excel Report
```bash
curl http://localhost:5000/api/exports/monthly/excel \
  -H "Authorization: Bearer YOUR_JWT_TOKEN" \
  -o report.xlsx
```

---

## 🗄️ Database

### View Data
```bash
# Open Prisma Studio (interactive browser UI)
npm run prisma:studio

# Or use SQLite CLI (if installed)
sqlite3 dev.db
sqlite> SELECT * FROM Biker;
sqlite> SELECT * FROM Brand;
sqlite> SELECT * FROM DailySale;
```

### Reset Database (⚠️ Deletes all data!)
```bash
rm dev.db
npm run prisma:migrate
npm run prisma:seed
```

### Backup Database
```bash
cp server/dev.db server/dev.db.backup
```

---

## 📊 Default Users (After Seeding)

| Email | Password | Role |
|-------|----------|------|
| admin@kanobikers.com | admin123 | ADMIN |
| user1@kanobikers.com | user123 | DATA_ENTRY |
| user2@kanobikers.com | user123 | DATA_ENTRY |
| user3@kanobikers.com | user123 | DATA_ENTRY |

---

## 🐛 Debugging

### Server Logs
```bash
# Development server shows logs in terminal
npm run dev
# Look for: [timestamp] METHOD /path
```

### Browser Console
```javascript
// Check JWT token
console.log(localStorage.getItem('token'))

// Check current user
fetch('/api/auth/me').then(r => r.json()).then(console.log)
```

### Database Inspection
```bash
# View all tables
npm run prisma:studio

# Run raw SQL
sqlite3 dev.db "SELECT COUNT(*) as total_sales FROM DailySale;"
```

---

## 🚢 Deployment Checklist

### Before Production
- [ ] Change `JWT_SECRET` in `.env` to a strong random string
- [ ] Set `DATABASE_URL` to production database (PostgreSQL recommended)
- [ ] Set `NODE_ENV=production`
- [ ] Build frontend: `npm run build`
- [ ] Build backend: `npm run build`
- [ ] Run migrations on production DB: `npm run prisma:migrate deploy`
- [ ] Enable HTTPS
- [ ] Set up logging/monitoring
- [ ] Create admin user for production
- [ ] Backup database regularly

### Deploy Server
```bash
# Using PM2 (recommended for Node.js)
pm2 start dist/index.js --name "kano-bikers-api"
pm2 startup
pm2 save
```

### Deploy Frontend
```bash
# Build produces a dist/ folder
npm run build

# Serve with any static server
npx http-server dist/
# OR use nginx, Apache, Vercel, Netlify, etc.
```

---

## 📈 Performance Optimization

### Database
- Indexes are pre-configured in schema.prisma
- Query counts are optimized (e.g., `findMany` with `include`)
- Consider connection pooling for PostgreSQL in production

### Frontend
- Vite handles code splitting automatically
- Tailwind CSS is optimized via PurgeCSS
- Consider lazy loading for report pages

### Caching
- Add Redis for session/query caching (optional)
- Implement service worker for offline support (optional)

---

## 🔐 Security Checklist

- [ ] Use HTTPS in production
- [ ] Never commit `.env` file
- [ ] Store secrets in environment variables only
- [ ] Rotate JWT_SECRET regularly
- [ ] Use bcrypt for all passwords (not plaintext)
- [ ] Validate all inputs server-side
- [ ] Limit API request rate (use express-rate-limit)
- [ ] Audit logs are being recorded
- [ ] CORS is configured appropriately
- [ ] SQL injection is prevented by Prisma

---

## 📞 Getting Help

1. **Check README.md** - Most common issues are covered
2. **Check server logs** - Run `npm run dev` and watch for errors
3. **Check browser console** - Open DevTools (F12) and check for errors
4. **Test API manually** - Use curl or Postman to test endpoints
5. **Inspect database** - Use `npm run prisma:studio` to check data
6. **Review Prisma docs** - https://www.prisma.io/docs/
7. **Review Express docs** - https://expressjs.com/

---

## 🎯 Useful Links

- **Prisma**: https://www.prisma.io/docs/
- **Express**: https://expressjs.com/
- **React**: https://react.dev
- **Vite**: https://vitejs.dev/
- **Tailwind**: https://tailwindcss.com/docs
- **Recharts**: https://recharts.org/
- **ExcelJS**: https://github.com/exceljs/exceljs
- **docx**: https://github.com/DefinitelyTyped/DefinitelyTyped

---

## 💡 Tips & Tricks

### Fast Development
```bash
# Use concurrent terminals to run both at once
# Terminal 1:
cd server && npm run dev

# Terminal 2 (new terminal):
cd client && npm run dev
```

### Hot Reloading
- **Backend**: Changes to `src/` auto-reload (via ts-node)
- **Frontend**: Changes auto-reload in browser (Vite)
- No manual restarts needed!

### Data Entry Tips
- Date field accepts YYYY-MM-DD format
- Quantity accepts decimals: 138.5, 10.0, 1.5
- Bikers and brands can't be deleted if they have historical sales (mark inactive instead)
- Use drag-fill in the entry grid to copy values (standard HTML behavior)

### Report Export Tips
- Excel exports are formatted with header shading and alternating row colors
- PDF uses Puppeteer (headless browser rendering)
- Word uses docx package for .docx format
- All exports are byte-for-byte compatible with MS Office

---

**Last Updated**: 2024-07-03
**Version**: 1.0.0
