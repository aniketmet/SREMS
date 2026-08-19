# SmartEstate AI

**An AI-powered real estate discovery and management ecosystem** connecting property seekers, builders, and administrators through intelligent search, immersive property experiences, real-time analytics, and permission-based lead generation.

> Not a CRUD listing site — a Smart AI-Powered Real Estate Discovery + Builder/Broker Management + Lead Generation Platform.

## Architecture

```
                    SMART ESTATE
                         │
             ┌───────────┴───────────┐
             │                       │
        PUBLIC WEBSITE          MANAGEMENT
        (Next.js 16)         Admin + Builder Dashboards
             │                       │
             └───────────┬───────────┘
                         │
                    REST API
                  (Express 5)
                         │
        ┌────────────────┼────────────────┐
        │                │                │
    PostgreSQL        Cloudinary       Socket.IO
                         │
                    AI Service (OpenAI)
```

## Tech Stack

| Layer | Technologies |
|-------|-------------|
| Frontend | Next.js, TypeScript, Tailwind CSS, TanStack Query, Framer Motion |
| Backend | Node.js, Express, Sequelize, JWT |
| Database | PostgreSQL (Neon-compatible) |
| Real-time | Socket.IO |
| AI | OpenAI API (graceful fallback without key) |
| Media | Cloudinary (optional) |

## Modules (18)

1. Public Property Discovery
2. Project Management
3. Property Management
4. Builder Management
5. Admin Dashboard
6. Builder Dashboard
7. Smart Search (AI natural language)
8. AI Assistant (floating chat)
9. AI Recommendations (match scoring)
10. Lead Generation (permission-based)
11. Outreach & Campaigns (consent-only)
12. Banner/Promotion Management
13. Analytics (live visitors)
14. Real-Time System (Socket.IO)
15. Maps & Location (Google Maps ready)
16. Media & Virtual Tours
17. Notifications
18. AI Builder Tools

## Quick Start

### Prerequisites
- Node.js 18+
- Docker (for PostgreSQL) or a Neon/PostgreSQL connection

### 1. Start Database

```bash
docker compose up -d
```

### 2. Install Dependencies

```bash
npm install
cd client && npm install
cd ../server && npm install
```

### 3. Configure Environment

```bash
cp server/.env.example server/.env
cp client/.env.local.example client/.env.local   # or use existing client/.env.local
```

Add optional keys to `server/.env`:
- `OPENAI_API_KEY` — enables full AI features
- `CLOUDINARY_*` — enables cloud media upload
- `GOOGLE_MAPS_API_KEY` — enables map embeds

### 4. Seed Database

```bash
cd server && npm run db:seed
```

### 5. Run Development

```bash
# From root
npm run dev
```

- **Public site:** http://localhost:3000
- **API:** http://localhost:5001/api/health
- **Admin login:** http://localhost:3000/admin/login
- **Builder login:** http://localhost:3000/builder/login

### Demo Credentials

| Role | Email | Password |
|------|-------|----------|
| Admin | admin@smartestate.com | admin123 |
| Builder | builder@abc.com | builder123 |

## Key Features

### Public (No Login Required)
- AI-powered natural language search: *"2 BHK near Hinjewadi under ₹80 Lakhs"*
- Property comparison with AI explanation
- Builder directory with project portfolios
- Local favorites (no account needed)
- Floating AI assistant
- Permission-based inquiry forms (callback, brochure, WhatsApp opt-in)

### Builder Dashboard
- Project & property management
- Inquiry tracking
- AI description & SEO generators
- Performance analytics

### Admin Dashboard
- Platform-wide analytics with live visitors
- Lead pipeline: NEW → CONTACTED → INTERESTED → FOLLOW-UP → QUALIFIED → CONVERTED
- Banner & promotion management
- **Permission-based outreach only** — campaigns target opted-in leads exclusively

## API Overview

| Endpoint | Description |
|----------|-------------|
| `GET /api/homepage` | Homepage aggregated data |
| `POST /api/search/ai` | AI natural language search |
| `GET /api/properties` | Property search with filters |
| `POST /api/compare` | Property comparison + AI summary |
| `POST /api/inquiries` | Lead submission with consent |
| `POST /api/ai/chat` | AI assistant chat |
| `GET /api/admin/dashboard` | Admin analytics |
| `GET /api/builder/dashboard` | Builder stats |

## Project Structure

```
SREMS/
├── client/                 # Next.js frontend
│   └── src/
│       ├── app/            # App router pages
│       ├── components/     # UI, property, ai, dashboard
│       └── lib/            # API client, utils
├── server/                 # Express backend
│   └── src/
│       ├── models/         # Sequelize models
│       ├── controllers/    # Route handlers
│       ├── services/       # AI, property services
│       ├── routes/         # API routes
│       └── sockets/        # Socket.IO
├── docker-compose.yml
└── README.md
```

## What Makes It Different

- **AI-first discovery** — natural language search, match scoring, assistant
- **Permission-based outreach** — no spam; explicit consent required
- **Real-time analytics** — live visitor tracking (aggregated, no PII)
- **Three-sided ecosystem** — seekers, builders, admins
- **Modern stack** — production-ready architecture for ITR/project demonstration

## License

MIT
# SREMS
