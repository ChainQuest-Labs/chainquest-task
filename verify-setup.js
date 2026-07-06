#!/usr/bin/env node

/**
 * ChainQuest Task Marketplace - Setup Verification Script
 * 
 * This script verifies that the project is properly set up and ready for development.
 * 
 * Usage:
 *   node verify-setup.js
 */

const fs = require('fs');
const path = require('path');
const { execSync } = require('child_process');

// ANSI color codes
const colors = {
  reset: '\x1b[0m',
  green: '\x1b[32m',
  red: '\x1b[31m',
  yellow: '\x1b[33m',
  blue: '\x1b[34m',
  cyan: '\x1b[36m',
  bold: '\x1b[1m',
};

function log(message, color = colors.reset) {
  console.log(`${color}${message}${colors.reset}`);
}

function success(message) {
  log(`✅ ${message}`, colors.green);
}

function error(message) {
  log(`❌ ${message}`, colors.red);
}

function warning(message) {
  log(`⚠️  ${message}`, colors.yellow);
}

function info(message) {
  log(`ℹ️  ${message}`, colors.cyan);
}

function header(message) {
  log(`\n${colors.bold}${colors.blue}${'='.repeat(60)}${colors.reset}`);
  log(`${colors.bold}${colors.blue}${message}${colors.reset}`);
  log(`${colors.bold}${colors.blue}${'='.repeat(60)}${colors.reset}\n`);
}

function checkFileExists(filePath, description) {
  if (fs.existsSync(filePath)) {
    success(`${description} exists`);
    return true;
  } else {
    error(`${description} not found: ${filePath}`);
    return false;
  }
}

function checkCommand(command, description) {
  try {
    execSync(`${command} --version`, { stdio: 'ignore' });
    success(`${description} is installed`);
    return true;
  } catch (e) {
    error(`${description} not found. Please install it.`);
    return false;
  }
}

function checkPackageJson(packagePath, packageName) {
  if (!fs.existsSync(packagePath)) {
    error(`${packageName} package.json not found`);
    return false;
  }

  try {
    const pkg = JSON.parse(fs.readFileSync(packagePath, 'utf8'));
    success(`${packageName} package.json is valid`);
    
    // Check for node_modules
    const nodeModulesPath = path.join(path.dirname(packagePath), 'node_modules');
    if (fs.existsSync(nodeModulesPath)) {
      success(`${packageName} dependencies installed`);
    } else {
      warning(`${packageName} dependencies not installed. Run: npm install --prefix ${path.dirname(packagePath)}`);
      return false;
    }
    
    return true;
  } catch (e) {
    error(`${packageName} package.json is invalid: ${e.message}`);
    return false;
  }
}

function main() {
  log(`${colors.bold}${colors.cyan}ChainQuest Task Marketplace - Setup Verification${colors.reset}`);
  log(`${colors.cyan}Organization: ChainQuest Labs${colors.reset}`);
  log(`${colors.cyan}Repository: blockchain-task-marketplace${colors.reset}\n`);

  let allChecks = true;

  // Check Node.js and npm
  header('1. System Prerequisites');
  allChecks &= checkCommand('node', 'Node.js');
  allChecks &= checkCommand('npm', 'npm');
  allChecks &= checkCommand('git', 'Git');
  
  info('Optional: Rust (for contract development)');
  checkCommand('rustc', 'Rust');
  checkCommand('cargo', 'Cargo');

  // Check project structure
  header('2. Project Structure');
  allChecks &= checkFileExists('package.json', 'Root package.json');
  allChecks &= checkFileExists('README.md', 'README.md');
  allChecks &= checkFileExists('REBRANDING_SUMMARY.md', 'Rebranding summary');
  allChecks &= checkFileExists('POST_REBRANDING_CHECKLIST.md', 'Post-rebranding checklist');
  
  // Check backend
  header('3. Backend');
  allChecks &= checkFileExists('backend/package.json', 'Backend package.json');
  allChecks &= checkFileExists('backend/tsconfig.json', 'Backend TypeScript config');
  allChecks &= checkFileExists('backend/src/index.ts', 'Backend entry point');
  allChecks &= checkPackageJson('backend/package.json', 'Backend');

  // Check frontend
  header('4. Frontend');
  allChecks &= checkFileExists('frontend/package.json', 'Frontend package.json');
  allChecks &= checkFileExists('frontend/tsconfig.json', 'Frontend TypeScript config');
  allChecks &= checkFileExists('frontend/src/main.tsx', 'Frontend entry point');
  allChecks &= checkFileExists('frontend/index.html', 'Frontend HTML');
  allChecks &= checkPackageJson('frontend/package.json', 'Frontend');

  // Check contracts
  header('5. Soroban Contract');
  allChecks &= checkFileExists('contracts/Cargo.toml', 'Contract Cargo.toml');
  allChecks &= checkFileExists('contracts/src/lib.rs', 'Contract source');

  // Check CI/CD workflows
  header('6. CI/CD Workflows');
  allChecks &= checkFileExists('.github/workflows/ci.yml', 'Main CI workflow');
  allChecks &= checkFileExists('.github/workflows/frontend-ci.yml', 'Frontend CI workflow');
  allChecks &= checkFileExists('.github/workflows/playwright-e2e.yml', 'E2E test workflow');
  allChecks &= checkFileExists('.github/workflows/docker-publish.yml', 'Docker publish workflow');

  // Check configuration files
  header('7. Configuration Files');
  allChecks &= checkFileExists('.eslintrc.json', 'ESLint config');
  allChecks &= checkFileExists('.prettierrc.json', 'Prettier config');
  allChecks &= checkFileExists('docker-compose.yml', 'Docker Compose config');
  allChecks &= checkFileExists('.gitignore', 'Git ignore file');

  // Check test directories
  header('8. Test Files');
  allChecks &= checkFileExists('backend/test', 'Backend test directory');
  allChecks &= checkFileExists('frontend/src', 'Frontend source (includes tests)');
  allChecks &= checkFileExists('playwright/tests', 'E2E test directory');

  // Check documentation
  header('9. Documentation');
  allChecks &= checkFileExists('docs/ARCHITECTURE.md', 'Architecture documentation');
  allChecks &= checkFileExists('docs/FAQ.md', 'FAQ');
  allChecks &= checkFileExists('CONTRIBUTING.md', 'Contributing guide');
  allChecks &= checkFileExists('SECURITY.md', 'Security policy');

  // Environment configuration
  header('10. Environment Configuration');
  if (checkFileExists('backend/.env', 'Backend .env file')) {
    success('Backend environment configured');
  } else {
    warning('Backend .env not found. Copy from backend/.env.example');
    checkFileExists('backend/.env.example', 'Backend .env.example');
  }

  // Check package versions
  header('11. Package Information');
  try {
    const rootPkg = JSON.parse(fs.readFileSync('package.json', 'utf8'));
    info(`Project Name: ${rootPkg.name}`);
    info(`Version: ${rootPkg.version}`);
    info(`Description: ${rootPkg.description}`);
    info(`License: ${rootPkg.license}`);
  } catch (e) {
    warning('Could not read root package.json');
  }

  // Summary
  header('Verification Summary');
  
  if (allChecks) {
    success('All critical checks passed! ✨');
    log(`\n${colors.green}${colors.bold}The project is properly set up and ready for development.${colors.reset}\n`);
    
    info('Next steps:');
    log('1. Install dependencies: npm run install:all');
    log('2. Configure environment: cp backend/.env.example backend/.env');
    log('3. Run tests: npm test');
    log('4. Start development: npm run dev:backend && npm run dev:frontend');
    log('5. Build project: npm run build');
  } else {
    error('Some checks failed. Please review the errors above.');
    log(`\n${colors.yellow}Refer to SETUP_GUIDE.md for detailed instructions.${colors.reset}\n`);
  }

  info('\nFor more information:');
  log('- Setup Guide: SETUP_GUIDE.md');
  log('- Rebranding Details: REBRANDING_SUMMARY.md');
  log('- Post-Setup Tasks: POST_REBRANDING_CHECKLIST.md');
  log('- Documentation: docs/');

  process.exit(allChecks ? 0 : 1);
}

main();
