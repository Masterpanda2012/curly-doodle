# Journaling App

A clean, minimal journaling app with AI-powered reflections. Built with Next.js, Supabase, and GPT-4-turbo.

## Features

- Freeform journaling with a clean, minimal UI
- AI-powered reflections and thought-provoking questions
- Append-only timeline of journal entries
- Click questions to continue writing
- Persistent storage with Supabase

## Setup

### 1. Install Dependencies

```bash
npm install
```

### 2. Set up Supabase

1. Create a new Supabase project at https://supabase.com
2. Run the SQL schema from `supabase-schema.sql` in your Supabase SQL editor
3. Get your Supabase URL and anon key from Project Settings > API

### 3. Configure Environment Variables

Create a `.env.local` file in the root directory:

```env
OPENAI_API_KEY=your_openai_api_key_here
NEXT_PUBLIC_SUPABASE_URL=your_supabase_url
NEXT_PUBLIC_SUPABASE_ANON_KEY=your_supabase_anon_key
GPT_MODEL=gpt-4-turbo
```

### 4. Run Development Server

```bash
npm run dev
```

Open [http://localhost:3000](http://localhost:3000) in your browser.

## Deployment to Vercel

1. Push your code to a Git repository
2. Import the project in Vercel
3. Add the environment variables in Vercel project settings
4. Deploy

The app will automatically deploy on every push to your main branch.

## Architecture

- **Frontend**: Next.js 14 (App Router) with React
- **Backend**: Next.js API Routes (serverless functions)
- **Database**: Supabase Postgres
- **AI**: OpenAI GPT-4-turbo

## Data Model

- **Blocks**: Append-only timeline entries
  - Type: `human` or `ai`
  - Content: Text (human) or JSON string (ai)
  - Order: Sequential index
  - Immutable once created

## License

MIT

