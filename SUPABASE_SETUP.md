# Connect English Quest to Supabase (free tier)

This guide prepares the cloud-progress backend for English Quest. The existing GitHub Pages site remains the student-facing website.

## What this first phase provides

- Individual Supabase sign-in.
- One cloud progress record per signed-in student.
- Separate course progress, mini-game progress, points, and best score.
- Database row-level security: a student can read and change only their own progress.
- No teacher dashboard yet; that is the next phase.

## 1. Create a Supabase project

1. Visit https://supabase.com/ and create a free account/project.
2. Choose a project name such as `english-quest` and a strong database password.
3. Choose a region reasonably close to your students.
4. Wait for the project to finish provisioning.

## 2. Create the progress table

1. Open the project's **SQL Editor**.
2. Open `supabase/schema.sql` from this repository.
3. Copy the complete SQL into the SQL Editor and run it.
4. In **Table Editor**, confirm that `student_progress` exists and that RLS is enabled.

The policies deliberately do not allow anonymous access. Students must be signed in.

## 3. Configure sign-in

In Supabase, open **Authentication → Providers → Email** and enable email/password sign-in.

For a first controlled pilot, keep email confirmation enabled if you can support the confirmation process. Use only an email address the student is permitted to use, with parent/guardian approval where required. Do not ask students to enter their full name, home address, school, phone number, or other unnecessary personal information.

You can later decide whether students self-register or whether accounts are created/invited by the teacher. That decision affects the safest classroom onboarding process.

## 4. Get the public project settings

Open **Project Settings → API** (or **Data API / API Keys**, depending on the dashboard version) and copy:

- Project URL
- The public publishable/anon key

These two values are intended for browser-side use when Row Level Security is correctly configured.

**Never copy or share the service-role key, database password, access token, or any secret key.** The service-role key bypasses row-level security and must never be placed in `index.html`.

## 5. Send the two public values for the website integration

Return to the English Quest conversation and provide the **Project URL** and **public publishable/anon key** only. I can then connect the login and cloud-sync code to the existing website.

Before students use it, we will test:
- Two different accounts do not see or overwrite each other's progress.
- A student can sign in on a second device and retrieve their progress.
- Existing locally saved progress is not silently overwritten during the first sync.
- Signing out does not leave the previous student's progress visible.

## Free-tier and privacy notes

Supabase's free plan has usage limits and may pause inactive projects. Check the current Supabase pricing and limits before a larger rollout. The site can keep its existing local progress as a fallback, but cloud sync requires an active Supabase project and internet access.

This first schema stores learning progress only. It does not store student names, emails, homework text, or recordings in the progress table. Authentication email addresses are handled by Supabase Auth. Add a teacher dashboard and teacher/student relationship only after the sign-in and isolation tests pass.
