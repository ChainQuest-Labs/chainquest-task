# ChainQuest Task Marketplace - Complete Setup Guide

**Organization:** ChainQuest Labs  
**Repository:** blockchain-task-marketplace  
**Description:** A decentralized task marketplace platform built on Stellar blockchain

---

## 📋 Table of Contents

1. [Prerequisites](#prerequisites)
2. [Quick Start](#quick-start)
3. [Installation Steps](#installation-steps)
4. [Running Tests](#running-tests)
5. [Building the Project](#building-the-project)
6. [Running Locally](#running-locally)
7. [Docker Setup](#docker-setup)
8. [Contract Deployment](#contract-deployment)
9. [CI/CD Setup](#cicd-setup)
10. [Troubleshooting](#troubleshooting)

---

## Prerequisites

### Required Software

1. **Node.js** (v20 or later)
   - Download from: https://nodejs.org/
   - Verify: `node --version`

2. **npm** (comes with Node.js)
   - Verify: `npm --version`

3. **Rust** (for Soroban contracts)
   - Install from: https://rustup.rs/
   - Verify: `rustc --version`
   - Add wasm32 target: `rustup target add wasm32-unknown-unknown`

4. **Git**
   - Download from: https://git-scm.com/
   - Verify: `git --version`

5. **Docker** (optional, for containerized development)
   - Download from: https://www.docker.com/
   - Verify: `docker --version`

### PowerShell Execution Policy (Windows Only)

If you encounter script execution errors on Windows, run PowerShell as Administrator and execute:

```powershell
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
```

---

## Quick Start

```bash
# Navigate to project directory
cd "c:\Users\USER\OneDrive\Music\st 3\blockchain-task-marketplace"

# Install all dependencies
npm install
npm --prefix backend install
npm --prefix frontend install

# Run tests
npm test

# Build the project
npm run build

# Start development servers
# Terminal 1: Backend
npm run dev:backend

# Terminal 2: Frontend  
npm run dev:frontend
```

---

## Installation Steps

### 1. Install Root Dependencies

```bash
cd "c:\Users\USER\OneDrive\Music\st 3\blockchain-task-marketplace"
npm install
```

This installs shared dependencies like ESLint, TypeScript, Prettier, and Husky.

### 2. Install Backend Dependencies

```bash
npm --prefix backend install
```

or

```bash
cd backend
npm install
cd ..
```

This installs:
- Express and middleware
- Stellar SDK
- Zod for validation
- Vitest for testing
- TypeScript and type definitions

### 3. Install Frontend Dependencies

```bash
npm --prefix frontend install
```

or

```bash
cd frontend
npm install
cd ..
```

This installs:
- React and React DOM
- Vite for building
- Testing libraries
- Recharts for analytics
- Lucide icons

### 4. Build Rust Contract

```bash
cd contracts

# Add wasm32 target (first time only)
rustup target add wasm32-unknown-unknown

# Build the contract
cargo build --target wasm32-unknown-unknown --release

# Run contract tests
cargo test

cd ..
```

---

## Running Tests

### Backend Tests

```bash
# Run all backend tests
npm --prefix backend test

# Run in watch mode
npm --prefix backend run test:watch

# Run with coverage
npm --prefix backend run test:coverage
```

**Expected Output:**
- All bounty lifecycle tests passing
- API endpoint tests passing
- Authentication tests passing
- Rate limiting tests passing
- Coverage report in `backend/coverage/`

### Frontend Tests

```bash
# Run all frontend tests
npm --prefix frontend test

# Run in watch mode
npm --prefix frontend run test:watch

# Run with coverage
npm --prefix frontend run test:coverage
```

**Expected Output:**
- Component tests passing
- Integration tests passing
- Accessibility tests passing
- Coverage report in `frontend/coverage/`

### Contract Tests

```bash
cd contracts
cargo test
```

**Expected Output:**
- All Rust unit tests passing
- Contract logic validated

### End-to-End Tests

```bash
# Install Playwright browsers (first time only)
npx playwright install

# Run E2E tests
npx playwright test

# Run with UI
npx playwright test --ui
```

---

## Building the Project

### Build Everything

```bash
npm run build
```

This builds both backend and frontend.

### Build Backend Only

```bash
npm --prefix backend run build
```

Output: `backend/dist/`

### Build Frontend Only

```bash
npm --prefix frontend run build
```

Output: `frontend/dist/`

### Build Contract

```bash
cd contracts
cargo build --target wasm32-unknown-unknown --release
```

Output: `contracts/target/wasm32-unknown-unknown/release/blockchain_task_marketplace.wasm`

---

## Running Locally

### Environment Configuration

1. **Backend Environment** (`backend/.env`):

```bash
# Copy example
cp backend/.env.example backend/.env
```

Edit `backend/.env`:

```env
PORT=3001
NODE_ENV=development
LOG_LEVEL=info

# GitHub Webhook (generate with: openssl rand -hex 20)
GITHUB_WEBHOOK_SECRET=your_webhook_secret_here

# Data Storage
BOUNTY_STORE_PATH=./data/bounties.json
BOUNTY_AUDIT_STORE_PATH=./data/audit.json

# Stellar Configuration
MAINTAINER_PUBLIC_KEY=GABC...YOUR_PUBLIC_KEY
ARBITER_ADDRESS=GXYZ...ARBITER_PUBLIC_KEY
SOROBAN_CONTRACT_ID=CONTRACT_ID_AFTER_DEPLOYMENT
SOROBAN_RPC_URL=https://rpc-futurenet.stellar.org

# Admin API (generate hash with: node scripts/hash-admin-key.js)
ADMIN_API_KEY_HASH=your_bcrypt_hash_here
```

2. **Frontend Environment** (`.env.local`):

```bash
VITE_API_URL=http://localhost:3001/api
```

### Start Development Servers

**Backend:**
```bash
npm run dev:backend
```

Server runs on: http://localhost:3001  
API available at: http://localhost:3001/api

**Frontend:**
```bash
npm run dev:frontend
```

Frontend runs on: http://localhost:3000

### Verify Everything Works

1. **Backend Health Check:**
```bash
curl http://localhost:3001/api/health
```

Expected response:
```json
{"status":"ok","timestamp":"..."}
```

2. **Deep Health Check:**
```bash
curl http://localhost:3001/api/health/deep
```

Expected response:
```json
{
  "overall": "up",
  "components": {
    "store": "up",
    "soroban": "up",
    "contract": "up",
    "auth": "up"
  },
  "timestamp": "..."
}
```

3. **Frontend:** Open browser to http://localhost:3000

---

## Docker Setup

### Build Docker Images

```bash
# Build all services
docker-compose build

# Build specific service
docker-compose build backend
docker-compose build frontend
```

### Run with Docker Compose

```bash
# Start all services
docker-compose up

# Start in detached mode
docker-compose up -d

# View logs
docker-compose logs -f

# Stop services
docker-compose down
```

### Docker Services

- **backend:** Port 3001
- **frontend:** Port 3000
- **nginx:** Port 80 (reverse proxy)

---

## Contract Deployment

### Deploy to Testnet

```bash
cd contracts

# Build optimized WASM
cargo build --target wasm32-unknown-unknown --release --locked

# Deploy contract (requires Stellar CLI)
stellar contract deploy \
  --wasm target/wasm32-unknown-unknown/release/blockchain_task_marketplace.wasm \
  --source <YOUR_SECRET_KEY> \
  --network testnet

# Save the contract ID (output of above command)
# Update backend/.env with SOROBAN_CONTRACT_ID

# Initialize contract
stellar contract invoke \
  --id <CONTRACT_ID> \
  --source <YOUR_SECRET_KEY> \
  --network testnet \
  -- initialize --arbiter <ARBITER_PUBLIC_KEY>
```

### Deploy to Futurenet

Replace `testnet` with `futurenet` in above commands.

Update `SOROBAN_RPC_URL` in backend/.env:
```
SOROBAN_RPC_URL=https://rpc-futurenet.stellar.org
```

---

## CI/CD Setup

### GitHub Repository Setup

1. **Create Repository:**
   ```bash
   # Create on GitHub: ChainQuestLabs/blockchain-task-marketplace
   
   # Initialize git (if not already)
   cd "c:\Users\USER\OneDrive\Music\st 3\blockchain-task-marketplace"
   git init
   git add .
   git commit -m "Initial commit: ChainQuest Task Marketplace"
   
   # Add remote
   git remote add origin https://github.com/ChainQuestLabs/blockchain-task-marketplace.git
   
   # Push to GitHub
   git branch -M main
   git push -u origin main
   ```

2. **Configure GitHub Secrets:**

Go to: `Settings > Secrets and variables > Actions`

Add the following secrets:
- `GITHUB_WEBHOOK_SECRET` - For webhook validation
- `ADMIN_API_KEY_HASH` - For admin endpoints
- `MAINTAINER_PUBLIC_KEY` - Stellar public key
- `ARBITER_ADDRESS` - Arbiter's Stellar address
- `SOROBAN_CONTRACT_ID` - Deployed contract ID

### CI Workflows

The project includes these workflows:

1. **ci.yml** - Main CI pipeline
   - Backend: lint, typecheck, test, coverage
   - Frontend: lint, typecheck, test, build
   - Contract: audit, build

2. **frontend-ci.yml** - Frontend-specific CI
   - Type-checking
   - Linting
   - Testing with coverage
   - Build verification

3. **playwright-e2e.yml** - End-to-end tests
4. **docker-publish.yml** - Docker image publishing
5. **codeql.yml** - Security scanning
6. **gitleaks.yml** - Secret scanning

All workflows run on pull requests and pushes to `main`.

---

## Troubleshooting

### Common Issues

#### 1. PowerShell Script Execution Error

**Error:** "running scripts is disabled on this system"

**Solution:**
```powershell
# Run PowerShell as Administrator
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
```

#### 2. npm install fails

**Error:** "Cannot find module" or "ENOENT"

**Solution:**
```bash
# Clear npm cache
npm cache clean --force

# Delete node_modules and package-lock.json
rm -rf node_modules package-lock.json
rm -rf backend/node_modules backend/package-lock.json
rm -rf frontend/node_modules frontend/package-lock.json

# Reinstall
npm install
npm --prefix backend install
npm --prefix frontend install
```

#### 3. Port Already in Use

**Error:** "Port 3000/3001 is already in use"

**Solution (Windows):**
```bash
# Find process using the port
netstat -ano | findstr :3000
netstat -ano | findstr :3001

# Kill the process (replace <PID> with actual process ID)
taskkill /PID <PID> /F
```

#### 4. Rust/Cargo Build Fails

**Error:** "wasm32-unknown-unknown" not found

**Solution:**
```bash
rustup target add wasm32-unknown-unknown
```

#### 5. TypeScript Compilation Errors

**Solution:**
```bash
# Backend
npm --prefix backend run typecheck

# Frontend
npm --prefix frontend run typecheck

# If errors persist, regenerate tsconfig.tsbuildinfo
rm backend/tsconfig.tsbuildinfo frontend/tsconfig.tsbuildinfo
```

#### 6. Tests Failing

**Solution:**
```bash
# Ensure environment is set correctly
cp backend/.env.example backend/.env

# Run tests with verbose output
npm --prefix backend test -- --reporter=verbose
npm --prefix frontend test -- --reporter=verbose
```

### Get Help

- **Documentation:** See `docs/` folder
- **Architecture:** `docs/ARCHITECTURE.md`
- **FAQ:** `docs/FAQ.md`
- **Rebranding Details:** `REBRANDING_SUMMARY.md`
- **Post-Rebranding Checklist:** `POST_REBRANDING_CHECKLIST.md`
- **GitHub Issues:** Create an issue on the repository

---

## Verification Checklist

After setup, verify:

- [ ] All dependencies installed successfully
- [ ] Backend tests pass: `npm --prefix backend test`
- [ ] Frontend tests pass: `npm --prefix frontend test`
- [ ] Contract builds: `cd contracts && cargo build`
- [ ] Contract tests pass: `cd contracts && cargo test`
- [ ] Backend runs: `npm run dev:backend` (http://localhost:3001)
- [ ] Frontend runs: `npm run dev:frontend` (http://localhost:3000)
- [ ] Health checks respond correctly
- [ ] TypeScript compiles without errors
- [ ] Linting passes without errors
- [ ] Docker builds successfully (optional)
- [ ] E2E tests pass (optional)

---

## Next Steps

1. ✅ Complete installation and verification
2. 📝 Configure environment variables
3. 🚀 Deploy contract to testnet
4. 🌐 Set up production deployment
5. 🔒 Configure security (secrets, CORS)
6. 📊 Set up monitoring and logging
7. 🧪 Run full test suite
8. 📚 Read through documentation
9. 🎯 Start development!

---

**Project Status:** ✅ Ready for Development  
**Last Updated:** January 2025  
**Organization:** ChainQuest Labs  
**License:** MIT
