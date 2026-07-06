# ChainQuest Task Marketplace - Quick Reference

**Organization:** ChainQuest Labs  
**Repository:** `ChainQuestLabs/blockchain-task-marketplace`  
**Description:** A decentralized task marketplace platform built on Stellar blockchain

---

## 🚀 Quick Commands

### Installation
```bash
# Install everything
npm run install:all

# Install individually
npm install                    # Root dependencies
npm --prefix backend install   # Backend dependencies
npm --prefix frontend install  # Frontend dependencies
```

### Development
```bash
# Backend (port 3001)
npm run dev:backend

# Frontend (port 3000)
npm run dev:frontend
```

### Testing
```bash
# All tests
npm test

# Backend tests
npm --prefix backend test
npm --prefix backend run test:watch
npm --prefix backend run test:coverage

# Frontend tests
npm --prefix frontend test

# Contract tests
cd contracts && cargo test

# E2E tests
npx playwright test
```

### Building
```bash
# Build everything
npm run build

# Build individually
npm --prefix backend run build
npm --prefix frontend run build

# Build contract
cd contracts && cargo build --target wasm32-unknown-unknown --release
```

### Linting & Type Checking
```bash
# Lint everything
npm run lint
npm run lint:fix

# Backend
npm --prefix backend run lint
npm --prefix backend run typecheck

# Frontend
npm --prefix frontend run lint
npm --prefix frontend run typecheck
```

### Docker
```bash
docker-compose build        # Build images
docker-compose up           # Start services
docker-compose up -d        # Start in background
docker-compose logs -f      # View logs
docker-compose down         # Stop services
```

---

## 📂 Project Structure

```
blockchain-task-marketplace/
├── backend/              # Express API + Node.js
│   ├── src/             # TypeScript source
│   ├── test/            # Vitest tests
│   ├── data/            # JSON data store
│   └── worker/          # Contract event indexer
├── frontend/            # React + Vite
│   ├── src/             # TypeScript components
│   └── .storybook/      # Storybook config
├── contracts/           # Soroban smart contracts (Rust)
│   └── src/             # Contract source
├── docs/                # Documentation
├── .github/workflows/   # CI/CD pipelines
├── playwright/          # E2E tests
├── scripts/             # Utility scripts
└── nginx/               # Reverse proxy config
```

---

## 🔗 Key URLs

### Local Development
- **Frontend:** http://localhost:3000
- **Backend API:** http://localhost:3001/api
- **Backend Health:** http://localhost:3001/api/health
- **Deep Health:** http://localhost:3001/api/health/deep

### API Endpoints
- `GET /api/health` - Health check
- `GET /api/health/deep` - Dependency health
- `GET /api/bounties` - List bounties
- `POST /api/bounties` - Create bounty
- `POST /api/bounties/:id/reserve` - Reserve bounty
- `POST /api/bounties/:id/submit` - Submit work
- `POST /api/bounties/:id/release` - Release payment
- `POST /api/bounties/:id/refund` - Refund escrow
- `GET /api/open-issues` - Get open GitHub issues

---

## ⚙️ Environment Variables

### Backend (`.env`)
```env
PORT=3001
NODE_ENV=development
LOG_LEVEL=info
GITHUB_WEBHOOK_SECRET=<generate-with-openssl>
BOUNTY_STORE_PATH=./data/bounties.json
BOUNTY_AUDIT_STORE_PATH=./data/audit.json
MAINTAINER_PUBLIC_KEY=<stellar-public-key>
ARBITER_ADDRESS=<arbiter-public-key>
SOROBAN_CONTRACT_ID=<deployed-contract-id>
SOROBAN_RPC_URL=https://rpc-futurenet.stellar.org
ADMIN_API_KEY_HASH=<bcrypt-hash>
```

### Frontend (`.env.local`)
```env
VITE_API_URL=http://localhost:3001/api
```

---

## 🔧 Useful Scripts

### Generate API Key Hash
```bash
node scripts/hash-admin-key.js
```

### Seed Test Data
```bash
node scripts/seed-bounties.js
```

### Load Testing
```bash
npm run load:test
```

### Generate OpenAPI Spec
```bash
npm run gen:openapi
```

---

## 🧪 Testing Checklist

- [ ] Backend unit tests: `npm --prefix backend test`
- [ ] Frontend tests: `npm --prefix frontend test`
- [ ] Contract tests: `cd contracts && cargo test`
- [ ] E2E tests: `npx playwright test`
- [ ] Type checking: `npm run typecheck`
- [ ] Linting: `npm run lint`
- [ ] Build verification: `npm run build`
- [ ] Docker build: `docker-compose build`

---

## 📦 Key Dependencies

### Backend
- **Framework:** Express.js
- **Blockchain:** @stellar/stellar-sdk
- **Validation:** Zod
- **Testing:** Vitest
- **Language:** TypeScript

### Frontend
- **Framework:** React 18
- **Build Tool:** Vite
- **Charts:** Recharts
- **Icons:** Lucide React
- **Testing:** Vitest + Testing Library

### Contract
- **Language:** Rust
- **Platform:** Soroban (Stellar)
- **Target:** wasm32-unknown-unknown

---

## 🚨 Common Issues & Solutions

### PowerShell Execution Policy (Windows)
```powershell
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
```

### Port Already in Use
```bash
# Windows
netstat -ano | findstr :3000
taskkill /PID <PID> /F

# Linux/Mac
lsof -ti:3000 | xargs kill -9
```

### Clear npm Cache
```bash
npm cache clean --force
rm -rf node_modules package-lock.json
npm install
```

### Rust Target Missing
```bash
rustup target add wasm32-unknown-unknown
```

---

## 📚 Documentation

- **Setup Guide:** [SETUP_GUIDE.md](SETUP_GUIDE.md)
- **Rebranding:** [REBRANDING_SUMMARY.md](REBRANDING_SUMMARY.md)
- **Checklist:** [POST_REBRANDING_CHECKLIST.md](POST_REBRANDING_CHECKLIST.md)
- **Architecture:** [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md)
- **Contributing:** [CONTRIBUTING.md](CONTRIBUTING.md)
- **FAQ:** [docs/FAQ.md](docs/FAQ.md)
- **Security:** [SECURITY.md](SECURITY.md)

---

## 🎯 Development Workflow

1. **Create Feature Branch**
   ```bash
   git checkout -b feature/your-feature-name
   ```

2. **Make Changes**
   - Edit code
   - Run tests locally
   - Fix linting issues

3. **Run Verification**
   ```bash
   npm run typecheck
   npm run lint
   npm test
   ```

4. **Commit Changes**
   ```bash
   git add .
   git commit -m "feat: your feature description"
   ```

5. **Push & Create PR**
   ```bash
   git push origin feature/your-feature-name
   ```

6. **CI/CD Runs Automatically**
   - Backend CI
   - Frontend CI
   - Contract audit
   - E2E tests
   - Security scans

---

## 🔒 Security

- **Webhook Secret:** Generate with `openssl rand -hex 20`
- **Admin API Key:** Hash with `node scripts/hash-admin-key.js`
- **Never commit secrets:** Use `.env` files (gitignored)
- **Scan for leaks:** GitHub Actions runs Gitleaks
- **Code scanning:** CodeQL runs automatically

---

## 🌐 Deployment

### Contract Deployment
```bash
cd contracts
cargo build --target wasm32-unknown-unknown --release
stellar contract deploy --wasm target/wasm32-unknown-unknown/release/blockchain_task_marketplace.wasm --network testnet
```

### Backend Deployment (Render/Railway)
- Set environment variables
- Deploy from GitHub
- Configure health check: `/api/health`

### Frontend Deployment (Vercel/Netlify)
- Connect GitHub repository
- Set build command: `npm run build`
- Set output directory: `dist`
- Set `VITE_API_URL` environment variable

---

## 📊 CI/CD Badges

Update README.md badge URL after repository creation:

```markdown
![CI](https://github.com/ChainQuestLabs/blockchain-task-marketplace/actions/workflows/ci.yml/badge.svg)
```

---

## 🤝 Contributing

1. Fork the repository
2. Create feature branch
3. Make changes with tests
4. Ensure CI passes
5. Submit pull request

See [CONTRIBUTING.md](CONTRIBUTING.md) for detailed guidelines.

---

## 📞 Support

- **Issues:** https://github.com/ChainQuestLabs/blockchain-task-marketplace/issues
- **Discussions:** GitHub Discussions
- **Documentation:** `/docs` folder
- **Stellar Docs:** https://developers.stellar.org/

---

## 📄 License

MIT License - See [LICENSE](LICENSE) file

---

**Status:** ✅ Ready for Development  
**Version:** 1.0.0  
**Organization:** ChainQuest Labs  
**Last Updated:** January 2025
