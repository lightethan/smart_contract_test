# Smart Contract Examining Project

This scaffold contains intentionally vulnerable contracts and failing demonstration tests to evaluate candidates on:

- Reentrancy fix
- Access control bug
- Integer underflow/overflow hardening
- Gas optimization

Quick start:

1. Install dependencies

```bash
npm install
```

2. Run tests

```bash
npx hardhat test
```

What you'll find:

- `contracts/` - intentionally vulnerable contracts (no solutions included)
- `test/` - demonstration tests that highlight the issues; many tests are "failing-by-design" or assert vulnerable behavior for candidates to fix

Guidance for use:

- Create a new issue per task and assign a candidate.
- Candidate should create a branch, add a failing unit test (if not present), implement a fix in contract(s), and add regression tests.
- PR must include a clear description, security considerations, gas impact profile, and migration notes if state changes.

The repository intentionally omits fixed/optimized implementations — candidates should provide fixes and optimizations as PRs.

# Smart Contract Examining Project

This scaffold contains vulnerable and fixed contracts to evaluate candidates on:

- Reentrancy fix
- Access control bug
- Integer underflow/overflow hardening
- Gas optimization

Quick start:

1. Install dependencies

```bash
npm install
```

2. Run tests

```bash
npx hardhat test
```

What you'll find:

- `contracts/` - vulnerable and fixed contracts
- `test/` - tests demonstrating vulnerabilities and verifying fixes

Use branches for candidate PRs. Each task can be a separate issue/branch with a failing test first, then a fix and tests.
