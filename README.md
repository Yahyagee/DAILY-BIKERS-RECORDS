# Kano Bikers Sales Tracker

A comprehensive full-stack web application for managing daily sales tracking for a cigarette/tobacco distribution business in Kano, Nigeria. This system replaces the Excel-based spreadsheet with a real, database-backed application with roles, reports, audit trails, and professional export capabilities.

## Features

### Core Features
- **Authentication & Roles**: Admin (full access), Data Entry (sales entry), Viewer (read-only)
- **Dashboard**: Real-time KPIs, top performers, low-activity alerts, sales trends
- **Daily Sales Entry**: Fast data-entry grid with bulk paste support, auto-save, and validation
- **Reports**: Daily, Weekly, Monthly, Annual summaries with flexible filtering
- **Per-Biker Scorecards**: Brand × Month matrix for individual performance tracking
- **Retailer Directory**: Manage shops and kiosks per biker with location, phone, and brand stocking info
- **Exports**: Excel (.xlsx), PDF, and Word (.docx) report generation
- **Audit Trail**: Track who changed what and when for all sales data
- **Data Import**: Migrate historical data from existing Excel workbook (24_KANO_BIKERS_v4.xlsx)

### Non-Functional Requirements
- ✅ Mobile-responsive design (Tailwind CSS)
- ✅ Offline-tolerant: failed saves are retried
- ✅ Decimal quantities supported (e.g., 138.5 units)
- ✅ Indexed database queries for fast report generation
- ✅ Comprehensive error handling and loading states

## Tech Stack

- **Frontend**: React 18 + TypeScript + Vite + Tailwind CSS + Recharts
- **Backend**: Node.js + Express + TypeScript
- **Database**: SQLite via Prisma ORM (easily upgradeable to PostgreSQL)
- **Auth**: JWT in httpOnly cookies + bcrypt
- **Exports**: ExcelJS (Excel), pdf-lib/Puppeteer (PDF), docx (Word)
- **Tools**: Axios for API calls

## Quick Start

### Prerequisites
- Node.js >= 18
- npm or yarn
- Git (optional, for version control)

### 1. Install Backend Dependencies

```bash
cd server
npm install
```

### 2. Setup Environment

Create a `.env` file in the `server` directory:

```bash
cp .env.example .env
```

The default `.env` will use a local SQLite database at `./dev.db`.

### 3. Initialize the Database

```bash
npm run prisma:migrate
```

This runs the initial migration and creates the database schema.

### 4. Seed Sample Data (Optional)

Populate the database with realistic demo data:

```bash
npm run prisma:seed
```

**Default Admin Credentials** (after seeding):
- Email: `admin@kanobikers.com`
- Password: `admin123`

### 5. Start the Backend Server

```bash
npm run dev
```

The API will be available at `http://localhost:5000`

### 6. Install Frontend Dependencies

In a new terminal:

```bash
cd client
npm install
```

### 7. Start the Frontend

```bash
npm run dev
```

The app will open at `http://localhost:5173`

---

## Data Model

### Core Tables

**User**
- `id`, `email` (unique), `password` (bcrypt hashed), `name`, `role` (ADMIN | DATA_ENTRY | VIEWER)
- `bikerId` (optional, for role-based access)
- Timestamps: `createdAt`, `updatedAt`

**Biker**
- `id`, `name` (unique), `active`, `createdAt`, `updatedAt`
- Stores field sales agents (CHINO, THEOPHILUS, GEZAWA, KABIRU, HEMBE, ANAS, SHARON, PRECIOUS)

**Brand**
- `id`, `name` (unique), `active`, `category` (optional, for grouping)
- Stores the 35 brands (BOHEM, ESSE, TIME, etc.)

**Retailer**
- `id`, `bikerId`, `name`, `location` (area/ward), `phoneNumber`, `active`
- Unique per (bikerId, name) — each biker has their own retailer network
- Linked via `retailerBrandStock` junction table (which brands a retailer stocks)

**DailySale** (Core Transaction)
- `id`, `date`, `bikerId`, `brandId`, `quantity` (decimal)
- Unique per (date, bikerId, brandId) — one row per date+brand+biker combo
- Indexed on: `date`, `bikerId`, `brandId`, `date+bikerId`

**AuditLog**
- `id`, `action` (CREATE | UPDATE | DELETE), `entityType`, `entityId`, `userId`, `changes` (JSON)
- Tracks all modifications for audit and compliance

**RetailerBrandStock** (Junction)
- `id`, `retailerId`, `brandId`, `createdAt`, `updatedAt`
- Links brands to retailers (many-to-many)

---

## API Endpoints

### Authentication
- `POST /api/auth/register` — Create a new user
- `POST /api/auth/login` — Login (returns JWT token)
- `GET /api/auth/me` — Get current user (requires token)

### Bikers (Admin only)
- `GET /api/bikers` — List all bikers
- `POST /api/bikers` — Create a biker
- `GET /api/bikers/:id` — Get biker details + retailers
- `PATCH /api/bikers/:id` — Update biker
- `DELETE /api/bikers/:id` — Delete biker (if no sales history)

### Brands (Admin only)
- `GET /api/brands` — List all brands
- `POST /api/brands` — Create a brand
- `GET /api/brands/:id` — Get brand details
- `PATCH /api/brands/:id` — Update brand
- `DELETE /api/brands/:id` — Delete brand (if no sales history)

### Retailers (Admin + Data Entry)
- `GET /api/retailers?bikerId=X` — List retailers for a biker (with search)
- `POST /api/retailers` — Create retailer (with brand stocking)
- `GET /api/retailers/:id` — Get retailer details
- `PATCH /api/retailers/:id` — Update retailer
- `DELETE /api/retailers/:id` — Delete retailer

### Daily Sales (Admin + Data Entry)
- `GET /api/sales?date=X&bikerId=Y&brandId=Z` — Query sales (with filters + date ranges)
- `POST /api/sales` — Upsert a single sale (date, bikerId, brandId, quantity)
- `POST /api/sales/bulk` — Bulk upsert multiple sales (for grid entry)
- `DELETE /api/sales/:id` — Delete a sale (admin only)

### Reports (Authenticated users)
- `GET /api/reports/daily?date=X` — Daily summary
- `GET /api/reports/weekly?startDate=X` — Weekly summary (Mon–Sun)
- `GET /api/reports/monthly?year=X&month=Y` — Monthly grid
- `GET /api/reports/annual?year=X` — Annual grid
- `GET /api/reports/biker/:bikerId/:year` — Biker scorecard (brand × month)
- `GET /api/reports/kpis` — Dashboard KPIs and alerts

### Exports (Authenticated users)
- `GET /api/exports/monthly/excel` — Download monthly report as Excel
- `GET /api/exports/monthly/pdf` — Download monthly report as PDF
- `GET /api/exports/monthly/word` — Download monthly report as Word

---

## Importing Existing Data

### Step 1: Prepare Your Excel File

Ensure you have the `24_KANO_BIKERS_v4.xlsx` workbook with:
- Worksheets named: `Jan DAILY`, `Feb DAILY`, ..., `Dec DAILY` (with date, biker, and brand columns)
- A `BRANDS MASTER` sheet listing all brands
- Bikers matching the 8 defined names

### Step 2: Run Dry-Run (Preview)

```bash
cd server
npm run import:excel:dry
```

This will:
- Count rows, brands, and bikers to be imported
- Report any mismatches or errors
- **Not modify the database**

Example output:
```
🔍 DRY RUN MODE

🚗 Ensuring all bikers exist...
📊 Processing "Jan DAILY"...
✅ Processed 250 sales from "Jan DAILY"
...
============================================================
📊 IMPORT SUMMARY
============================================================
✅ Bikers: 8
✅ Brands: 35
📈 Sales Records: 8500
⚠️  Unknown bikers: (none)
⚠️  Unknown brands: (none)
============================================================
✅ Dry run completed. No changes written to database.
💡 To actually import, run: npm run import:excel
```

### Step 3: Run Actual Import

Once confirmed, import for real:

```bash
npm run import:excel
```

The script will:
- Create bikers if missing
- Create brands if missing
- Insert all daily sales as DailySale records (upsert to avoid duplicates)
- Create an audit log entry for each insert

---

## Project Structure

```
.
├── client/
│   ├── src/
│   │   ├── components/         # Reusable UI components (Layout, etc.)
│   │   ├── hooks/              # Custom React hooks (useAuth)
│   │   ├── pages/              # Page components (Dashboard, DailySales, Reports, Settings)
│   │   ├── services/           # API service (axios instance + endpoints)
│   │   ├── styles/             # Tailwind CSS configuration
│   │   ├── App.tsx             # Main app with routes
│   │   └── main.tsx            # React entry point
│   ├── index.html              # HTML template
│   ├── vite.config.ts          # Vite configuration
│   ├── tsconfig.json           # TypeScript config
│   ├── tailwind.config.js      # Tailwind configuration
│   └── package.json
│
├── server/
│   ├── src/
│   │   ├── controllers/        # Route handlers (auth, bikers, brands, sales, reports, exports)
│   │   ├── middleware/         # Express middleware (auth, error handling)
│   │   ├── routes/             # API routes
│   │   ├── services/           # Business logic (if needed)
│   │   ├── utils/              # Helper functions (JWT, errors)
│   │   └── index.ts            # Express app entry point
│   ├── prisma/
│   │   ├── schema.prisma       # Database schema
│   │   ├── seed.ts             # Seed script for demo data
│   │   └── migrations/         # Auto-generated migration files
│   ├── scripts/
│   │   └── importExcel.ts      # Import script for existing workbook
│   ├── .env.example            # Environment variables template
│   ├── tsconfig.json           # TypeScript config
│   └── package.json
│
└── README.md (this file)
```

---

## Usage

### 1. Login

Go to http://localhost:5173 and login with:
- **Email**: admin@kanobikers.com
- **Password**: admin123

### 2. View Dashboard

See real-time KPIs, top performers, and alerts.

### 3. Enter Daily Sales

1. Go to **Daily Sales Entry**
2. Select a date and biker
3. Enter quantities for each brand (or paste from Excel)
4. Click **Save Sales**

### 4. View Reports

1. Go to **Reports**
2. Select report type (Monthly or Annual), year, and month
3. View the grid (brand × biker)
4. Export as Excel, PDF, or Word

### 5. Manage Bikers & Brands (Admin only)

1. Go to **Settings**
2. Add/remove bikers or brands
3. Changes are reflected immediately in daily sales entry and reports

### 6. Access Retailer Directory

Currently integrated into the database. Can be accessed via API or extended with a dedicated UI page.

---

## Configuration Notes

### Making Decisions During Setup

The implementation assumes:

1. **Data Entry users can enter sales for any biker** — This allows flexible office staff data entry. Admin can later refine permissions at the role level.

2. **Brands remain flat (not grouped by category)** — The schema supports optional `category` field for future grouping (e.g., BOHEM, ESSE, TIME), but the UI treats all 35 brands equally.

3. **Weekly summaries start on Monday (weekStart=1)** — Configurable in `reportsController.ts` if you prefer Sunday.

4. **SQLite for local dev, easy migration to PostgreSQL** — Just change `DATABASE_URL` in `.env` to a PostgreSQL connection string and re-run migrations.

---

## Security Best Practices

- ✅ Passwords are bcrypt-hashed
- ✅ JWT tokens stored in httpOnly cookies (secure)
- ✅ Audit log tracks all data changes
- ✅ Role-based access control (ADMIN vs DATA_ENTRY vs VIEWER)
- ✅ Bikers/Brands are deactivated, not deleted, to preserve history
- ✅ Input validation on all endpoints
- ⚠️ Change `JWT_SECRET` in `.env` to a strong random string in production
- ⚠️ Use HTTPS in production
- ⚠️ Store sensitive config in environment variables (not in code)

---

## Troubleshooting

### "Cannot find module" errors on npm start

```bash
rm -rf node_modules package-lock.json
npm install
```

### Database is locked / migration fails

If using SQLite and it's locked:

```bash
rm -f server/dev.db server/dev.db-journal
npm run prisma:migrate
npm run prisma:seed
```

### Ports already in use

- **Backend (5000)**: `lsof -i :5000` (Mac/Linux) or `netstat -ano | findstr :5000` (Windows)
- **Frontend (5173)**: Same, with port 5173

### Import script doesn't find the workbook

Set `IMPORT_FILE_PATH` in `.env`:

```
IMPORT_FILE_PATH="/path/to/24_KANO_BIKERS_v4.xlsx"
```

Or place the file at `server/24_KANO_BIKERS_v4.xlsx` (default location).

---

## Future Enhancements

- [ ] Brand categories / grouping UI
- [ ] Real-time dashboards with WebSocket updates
- [ ] Email report scheduling
- [ ] Mobile app (React Native)
- [ ] Multi-language support (English + Hausa)
- [ ] Geolocation tracking for bikers
- [ ] Retailer map view with inventory levels
- [ ] Predictive sales forecasting
- [ ] Integration with payment gateways

---

## Support & Contact

For bugs, feature requests, or questions, please open an issue or contact the development team.

---

## License

Proprietary. All rights reserved.
