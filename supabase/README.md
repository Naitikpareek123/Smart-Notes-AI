# SmartNotes AI - Supabase Database & Backend Setup Guide

Follow these quick steps to setup your database and connect it with your Flutter app:

---

## Step 1: Execute SQL Schema & Tables
1. Open your project on [Supabase Dashboard](https://supabase.com/dashboard).
2. Go to **SQL Editor** in the left sidebar.
3. Click **New Query**.
4. Copy the entire contents of [`supabase/migrations/001_initial_schema.sql`](file:///N:/flutter/Flutter%20project/Smart-Notes-AI/supabase/migrations/001_initial_schema.sql) and paste it into the editor.
5. Click **Run**.
   > This creates all 10 tables (`profiles`, `folders`, `notes`, `documents`, `voice_recordings`, `tags`, `note_tags`, `ai_history`, `flashcards`, `quizzes`), foreign keys, performance indexes, the new user auto-sync trigger, and Row Level Security (RLS) policies.

---

## Step 2: Configure Storage Buckets & Policies
1. In the Supabase SQL Editor, open another **New Query**.
2. Copy and paste the contents of [`supabase/migrations/002_storage_setup.sql`](file:///N:/flutter/Flutter%20project/Smart-Notes-AI/supabase/migrations/002_storage_setup.sql).
3. Click **Run**.
   > This automatically provisions the `documents`, `voice_recordings`, and `avatars` storage buckets along with user-scoped isolation security policies.

---

## Step 3: Deploy the Gemini AI Edge Function (Optional for AI)
1. In your terminal inside the project root:
   ```bash
   npx supabase functions deploy gemini-ai --project-ref <your-project-ref>
   ```
2. Set your Gemini API key secret in Supabase:
   ```bash
   npx supabase secrets set GEMINI_API_KEY=your_gemini_api_key_here
   ```

---

## Step 4: Connect to Flutter Application
1. Go to **Project Settings** -> **API** in the Supabase Dashboard.
2. Copy:
   - **Project URL**
   - **anon public key**
3. Open [`lib/core/constants/supabase_config.dart`](file:///N:/flutter/Flutter%20project/Smart-Notes-AI/lib/core/constants/supabase_config.dart).
4. Replace:
   ```dart
   static const String supabaseUrl = 'https://YOUR_PROJECT_ID.supabase.co';
   static const String supabaseAnonKey = 'YOUR_ANON_KEY';
   ```
