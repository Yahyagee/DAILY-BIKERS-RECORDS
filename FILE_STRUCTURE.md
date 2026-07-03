DAILY BIKERS REPORTS/
│
├── 📘 README.md                          ← START HERE: Full documentation
├── 📗 BUILD_SUMMARY.md                   ← What's been built & how to use it
├── setup.sh                              ← Automated setup (Mac/Linux)
├── setup.bat                             ← Automated setup (Windows)
├── .gitignore
│
├── 📁 server/                            ← BACKEND: Express API
│   ├── package.json                      ← Dependencies & npm scripts
│   ├── tsconfig.json                     ← TypeScript configuration
│   ├── .env.example                      ← Environment template (copy to .env)
│   ├── .gitignore
│   │
│   ├── 📁 src/
│   │   ├── index.ts                      ← Express app entry point
│   │   │
│   │   ├── 📁 controllers/               ← Request handlers (business logic)
│   │   │   ├── authController.ts         ← Register, login, getCurrentUser
│   │   │   ├── bikerController.ts        ← CRUD for bikers
│   │   │   ├── brandController.ts        ← CRUD for brands
│   │   │   ├── retailerController.ts     ← CRUD for retailers
│   │   │   ├── salesController.ts        ← Daily sales upsert, bulk operations
│   │   │   ├── reportsController.ts      ← Daily/Weekly/Monthly/Annual summaries
│   │   │   └── exportsController.ts      ← Excel/PDF/Word generation
│   │   │
│   │   ├── 📁 routes/                    ← API route definitions
│   │   │   ├── auth.ts
│   │   │   ├── bikers.ts
│   │   │   ├── brands.ts
│   │   │   ├── retailers.ts
│   │   │   ├── sales.ts
│   │   │   ├── reports.ts
│   │   │   └── exports.ts
│   │   │
│   │   ├── 📁 middleware/
│   │   │   └── auth.ts                   ← JWT verification, role checks
│   │   │
│   │   ├── 📁 utils/
│   │   │   ├── jwt.ts                    ← Token generation & verification
│   │   │   └── errors.ts                 ← Custom error classes
│   │   │
│   │   └── 📁 services/                  ← (Optional: business logic layer)
│   │
│   ├── 📁 prisma/
│   │   ├── schema.prisma                 ← DATABASE SCHEMA (6 tables + junction)
│   │   ├── seed.ts                       ← Demo data seeding script
│   │   │
│   │   └── 📁 migrations/                ← Auto-generated migration files
│   │       └── (created by: npm run prisma:migrate)
│   │
│   └── 📁 scripts/
│       └── importExcel.ts                ← Excel importer (dry-run + actual)
│
├── 📁 client/                            ← FRONTEND: React app
│   ├── package.json                      ← Dependencies & npm scripts
│   ├── index.html                        ← HTML template
│   ├── vite.config.ts                    ← Vite bundler config
│   ├── tsconfig.json                     ← TypeScript config
│   ├── tsconfig.node.json                ← TypeScript for tooling
│   ├── tailwind.config.js                ← Tailwind CSS config
│   ├── postcss.config.js                 ← PostCSS config
│   ├── .gitignore
│   │
│   └── 📁 src/
│       ├── main.tsx                      ← React entry point
│       ├── App.tsx                       ← Main app component (routing)
│       │
│       ├── 📁 components/
│       │   └── Layout.tsx                ← Sidebar + top bar (used by all pages)
│       │
│       ├── 📁 pages/
│       │   ├── LoginPage.tsx             ← Email/password login
│       │   ├── DashboardPage.tsx         ← KPIs, top performers, alerts
│       │   ├── DailySalesPage.tsx        ← Data entry grid (all brands)
│       │   ├── ReportsPage.tsx           ← Monthly/Annual summaries + exports
│       │   └── SettingsPage.tsx          ← Admin: manage bikers & brands
│       │
│       ├── 📁 hooks/
│       │   └── useAuth.tsx               ← Auth context & custom hook
│       │
│       ├── 📁 services/
│       │   └── api.ts                    ← Axios instance + API client
│       │
│       └── 📁 styles/
│           └── index.css                 ← Global Tailwind CSS setup
│
└── 📁 node_modules/                      ← (auto-created by: npm install)
