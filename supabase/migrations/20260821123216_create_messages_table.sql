/*
# Create messages table (single-tenant, no auth)

1. New Tables
- `messages`
- `id` (uuid, primary key)
- `name` (text, not null) — sender's full name
- `email` (text, not null) — sender's email address
- `message` (text, not null) — the message body
- `submitted_at` (timestamptz) — when the message was submitted
2. Security
- Enable RLS on `messages`.
- Allow anyone (anon + authenticated) to INSERT — this is a public contact form.
- Allow anyone (anon + authenticated) to SELECT — the owner inbox reads messages without a login screen.
- No UPDATE or DELETE policies: messages are append-only.
*/

CREATE TABLE IF NOT EXISTS messages (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  name text NOT NULL,
  email text NOT NULL,
  message text NOT NULL,
  submitted_at timestamptz NOT NULL DEFAULT now()
);

ALTER TABLE messages ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "anyone_insert_message" ON messages;
CREATE POLICY "anyone_insert_message"
ON messages FOR INSERT
TO anon, authenticated WITH CHECK (true);

DROP POLICY IF EXISTS "anyone_select_messages" ON messages;
CREATE POLICY "anyone_select_messages"
ON messages FOR SELECT
TO anon, authenticated USING (true);
