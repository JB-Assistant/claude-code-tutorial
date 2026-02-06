# Claude Code Workflow Patterns

This guide covers common workflow patterns when using Claude Code for development.

## Table of Contents

1. [Web Development Workflow](#web-development-workflow)
2. [Debugging with Playwright MCP](#debugging-with-playwright-mcp)
3. [Code Review Process](#code-review-process)
4. [Refactoring Large Codebases](#refactoring-large-codebases)
5. [API Development Workflow](#api-development-workflow)
6. [Testing Workflow](#testing-workflow)
7. [Documentation Workflow](#documentation-workflow)
8. [Deployment Workflow](#deployment-workflow)

---

## Web Development Workflow

### Starting a New Feature

```
# 1. Check current state
> git status

# 2. Create feature branch
> git checkout -b feature/user-dashboard

# 3. Create the page
> Create a new Next.js page at app/dashboard/page.tsx that shows user stats

# 4. Build the components
> Create a UserStats component in components/dashboard/UserStats.tsx
> Add a RecentActivity component for showing latest actions

# 5. Connect to API
> Create an API route at app/api/user/stats/route.ts
> Update the components to fetch data from the API

# 6. Add loading and error states
> Add loading skeletons to the dashboard
> Add error boundary and error UI

# 7. Style the components
> Apply Tailwind classes for responsive design
> Ensure dark mode support

# 8. Test locally
> Run the dev server
> Navigate to localhost:3000/dashboard (using Playwright MCP)
> Take screenshots and verify the layout

# 9. Commit
> git add .
> git commit -m "feat: add user dashboard with stats and activity"

# 10. Push
> git push origin feature/user-dashboard
```

### Iterative Development Loop

```
# Quick iteration cycle
> Make the sidebar sticky on scroll
> Run dev server
> Screenshot the page
> The sidebar isn't sticking — fix the CSS
> Screenshot again
> Looks good, commit
```

---

## Debugging with Playwright MCP

### Visual Debugging

```
# 1. Start your app
> Run npm run dev

# 2. Navigate to the page
> Navigate to http://localhost:3000/login

# 3. Take a baseline screenshot
> Take a screenshot

# 4. Interact with the page
> Click the email input field
> Type "test@example.com"
> Click the password field
> Type "password123"
> Click the submit button

# 5. Check results
> Take a screenshot
> Get the page HTML
> Check for error messages

# 6. Inspect elements
> Get the HTML of the error message element
> The text says "Invalid credentials"

# 7. Fix and verify
> Fix the auth logic in lib/auth.ts
> Refresh the page
> Try logging in again
> Screenshot to verify it works
```

### Automated Testing Flow

```
# 1. Navigate to feature
> Navigate to http://localhost:3000/checkout

# 2. Fill form
> Fill in the shipping address form with test data

# 3. Submit and verify
> Click the place order button
> Wait for navigation to confirmation page
> Assert the URL is /checkout/success
> Screenshot the confirmation
```

---

## Code Review Process

### Asking for Review

```
# 1. Create subagent for review
> @reviewer review the current branch changes

# 2. Reviewer analyzes
The reviewer subagent:
- Runs git diff to see changes
- Reads modified files
- Checks against project rules
- Identifies potential issues

# 3. Get feedback
Reviewer reports:
- Found 2 issues in auth.ts
- Missing input validation
- Consider extracting the password check to a function

# 4. Address feedback
> Fix the input validation in auth.ts
> Extract password validation to a separate function

# 5. Re-review
> @reviewer verify the fixes

# 6. Finalize
> Commit the fixes
> Push to PR
```

### Self-Review Checklist

```
> Review my changes against our coding standards
Check:
- TypeScript strict mode compliance
- Component prop types defined
- Error handling in place
- Tests added/updated
- No console.log statements
- Proper error messages
```

---

## Refactoring Large Codebases

### Parallel Refactoring Strategy

```
# 1. Analyze codebase
> Find all files that import the old logger

# 2. Plan refactoring
Main agent coordinates:
- @migrator-libs — Update library code
- @migrator-app — Update application code  
- @migrator-tests — Update test files

# 3. Execute in parallel
> @migrator-libs replace old logger with new pino logger in lib/
> @migrator-app update all imports in app/ directory
> @migrator-tests update test mocks and assertions

# 4. Verify results
> Wait for all subagents to complete
> @verifier check that all imports are updated
> Run the test suite

# 5. Clean up
> Remove old logger implementation
> Run full test suite
> Commit "refactor: migrate to pino logger"
```

### Incremental Refactoring

```
# For large changes, do it incrementally

# Week 1: Extract utilities
> Extract string helpers to lib/strings.ts
> Extract date helpers to lib/dates.ts

# Week 2: Component refactoring  
> Break down monolithic Dashboard component
> Extract Sidebar, Header, Content components

# Week 3: Type improvements
> Replace generic 'any' types
> Add proper interfaces for API responses

# Each step:
> Make changes
> Run tests
> Commit
> Move to next
```

---

## API Development Workflow

### Creating a New Endpoint

```
# 1. Define the contract
> Create TypeScript types for the request/response at types/api.ts

# 2. Implement the handler
> Create the API route at app/api/users/route.ts
> Implement GET for listing users
> Implement POST for creating users

# 3. Add validation
> Add Zod schema for request validation
> Validate input before processing

# 4. Add authentication
> Check for valid session token
> Return 401 if not authenticated

# 5. Test the endpoint
> Run the dev server
> Test GET /api/users with curl
> Test POST /api/users with test data
> Verify error responses

# 6. Document
> Add JSDoc comments to the handler
> Update API documentation

# 7. Commit
> Commit "feat: add users API endpoints"
```

### API Testing with MCP

```
# Using HTTP MCP server:

> Send GET request to http://localhost:3000/api/users
> Verify status is 200
> Verify response has users array

> Send POST request to http://localhost:3000/api/users
  with body {"name": "John", "email": "john@example.com"}
> Verify status is 201
> Verify response contains created user with id
```

---

## Testing Workflow

### TDD Cycle with Claude Code

```
# 1. Write failing test
> Create a test for the new feature
> Run tests — they should fail

# 2. Implement feature
> Write minimal code to make test pass
> Run tests — they should pass

# 3. Refactor
> Clean up the implementation
> Run tests — still passing

# 4. Repeat
> Next feature...
```

### Regression Testing

```
# Before major change:
> Run the full test suite
> Note any currently failing tests

# After changes:
> Run tests again
> Compare results
> Fix any new failures

# Specific area testing:
> Run tests matching "auth"
> Run tests for modified files only
```

### Test Generation

```
# Generate tests for existing code:
> Write unit tests for the calculateTotal function
> Cover edge cases: empty cart, negative values, discounts

> Add integration tests for the checkout flow
> Test successful checkout
> Test failed payment
> Test inventory validation
```

---

## Documentation Workflow

### Code Documentation

```
# Add JSDoc to functions:
> Add JSDoc comments to all exported functions in lib/utils.ts
> Include param types, return types, and examples

# Update README:
> Update the README with the new installation steps
> Add section about environment variables
> Include screenshot of the dashboard
```

### API Documentation

```
# Generate from code:
> Extract all API endpoints and generate documentation
> Include request/response examples
> Document error responses

# Using OpenAPI:
> Update the OpenAPI spec with new endpoints
> Validate the spec
> Generate client SDK
```

---

## Deployment Workflow

### Pre-deployment Checklist

```
# 1. Verify tests
> Run all tests
> Check coverage report

# 2. Check build
> Run production build
> Check for build errors
> Verify bundle size

# 3. Database
> Check pending migrations
> Review migration safety
> Backup production data

# 4. Environment
> Verify env vars are set
> Check secrets are in place

# 5. Deploy
> Deploy to staging first
> Run smoke tests on staging
> Deploy to production
> Monitor error rates
```

### Staged Deployment

```
# Deploy to staging:
> Deploy to staging environment
> Run automated smoke tests
> Manual verification with Playwright MCP

# Canary deployment:
> Deploy to 10% of production
> Monitor for 30 minutes
> Deploy to 50%
> Monitor
> Full deployment

# Rollback if needed:
> Rollback to previous version
> Check error rates recover
```

---

## Multi-Agent Workflows

### Feature Team Pattern

```
# Complex feature requiring multiple areas:
> @backend-dev create the database schema and API
> @frontend-dev build the UI components
> @qa-dev write test cases and test the integration

# Daily standup style:
> @backend-dev report status
> @frontend-dev report status
> @qa-dev report status

# Blockers:
> @backend-dev what's blocking you?
> API needs authentication — @frontend-dev can you provide the auth token?
```

### Research and Development

```
# Research phase:
> @researcher find the best library for charting in React
> Compare Recharts, Victory, and Chart.js
> Report findings

# Decision:
Based on research, proceed with Recharts

# Implementation:
> @implementer add Recharts to the project
> Create reusable chart components
> Add examples to the style guide
```

---

## Tips for All Workflows

1. **Commit frequently**: Don't let changes pile up
2. **Test as you go**: Run tests after each significant change
3. **Use subagents wisely**: Don't spawn for trivial tasks
4. **Stay organized**: Keep CLAUDE.md updated with decisions
5. **Document**: Add comments for complex logic
6. **Review**: Use subagents for code review
7. **Monitor**: Watch costs and context window usage
