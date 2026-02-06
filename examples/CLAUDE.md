# My Awesome Project

## Overview
A modern web application for managing tasks and projects. Built with Next.js 14 and TypeScript.

## Tech Stack
- **Framework**: Next.js 14 (App Router)
- **Language**: TypeScript (strict mode)
- **Styling**: Tailwind CSS
- **Database**: PostgreSQL with Prisma ORM
- **Auth**: NextAuth.js with Google OAuth
- **Testing**: Vitest + React Testing Library
- **Deployment**: Vercel

## Architecture

```
my-project/
├── app/                    # Next.js app router
│   ├── (auth)/            # Auth group routes
│   ├── api/               # API routes
│   ├── dashboard/         # Dashboard pages
│   └── layout.tsx         # Root layout
├── components/            # React components
│   ├── ui/               # Reusable UI components
│   └── features/         # Feature-specific components
├── lib/                   # Utility functions
│   ├── utils.ts          # General utilities
│   ├── auth.ts           # Auth helpers
│   └── api.ts            # API helpers
├── types/                 # TypeScript types
├── prisma/                # Database schema
└── tests/                 # Test files
```

## Development Commands

```bash
# Start development server
npm run dev

# Run tests
npm test                    # Run all tests
npm run test:watch         # Watch mode
npm run test:coverage      # With coverage

# Database
npm run db:generate        # Generate Prisma client
npm run db:migrate         # Run migrations
npm run db:studio          # Open Prisma Studio

# Code quality
npm run lint               # ESLint
npm run lint:fix           # Fix ESLint issues
npm run type-check         # TypeScript check
npm run format             # Format with Prettier

# Build and deploy
npm run build              # Production build
npm run start              # Start production server
```

## Coding Conventions

### TypeScript
- Use strict mode always
- Prefer `interface` over `type` for objects
- Use explicit return types on exported functions
- Avoid `any` — use `unknown` with type guards

### React
- Use functional components with hooks
- Props interface named `{ComponentName}Props`
- Use `children` prop explicitly typed
- Prefer composition over inheritance

### File Organization
- Components: `PascalCase.tsx`
- Utilities: `camelCase.ts`
- Constants: `SCREAMING_SNAKE_CASE`
- One component per file (rule of thumb)
- Max 300 lines per file — split if bigger

### Styling
- Use Tailwind CSS utility classes
- Custom CSS only when necessary
- Use `cn()` utility for conditional classes
- Follow mobile-first responsive design

### Testing
- Colocate tests with components (`Component.test.tsx`)
- Use descriptive test names
- Mock external dependencies
- Test behavior, not implementation

## Environment Variables

Required in `.env.local`:

```env
# Database
DATABASE_URL="postgresql://user:pass@localhost:5432/dbname"

# Auth
NEXTAUTH_URL="http://localhost:3000"
NEXTAUTH_SECRET="your-secret-key"
GOOGLE_CLIENT_ID="your-google-client-id"
GOOGLE_CLIENT_SECRET="your-google-client-secret"

# API Keys (if needed)
OPENAI_API_KEY="your-api-key"
```

## Common Workflows

### Adding a New Feature
1. Create feature branch: `git checkout -b feature/name`
2. Update types if needed
3. Create/update components
4. Add tests
5. Update documentation
6. Run full test suite: `npm test && npm run lint && npm run type-check`
7. Commit with conventional commit message
8. Push and create PR

### Database Changes
1. Update `prisma/schema.prisma`
2. Run `npm run db:generate`
3. Create migration: `npx prisma migrate dev --name describe_change`
4. Update seed data if needed
5. Test locally
6. Commit schema and migration files

### Debugging
- Use `console.log` sparingly — prefer debugger
- Check browser DevTools for frontend issues
- Use `npm run type-check` to catch type errors early
- Run `npm run lint` to catch style issues

## Troubleshooting

### Build fails
- Check all env vars are set
- Run `npm run type-check` for type errors
- Clear `.next/` cache: `rm -rf .next`

### Database issues
- Verify `DATABASE_URL` is correct
- Run `npm run db:generate` after schema changes
- Check migrations are up to date

### Test failures
- Run with `--reporter=verbose` for details
- Check for missing mocks
- Verify test environment has required env vars

## Links

- [Next.js Docs](https://nextjs.org/docs)
- [Tailwind CSS Docs](https://tailwindcss.com/docs)
- [Prisma Docs](https://www.prisma.io/docs)
- [Project README](./README.md)
