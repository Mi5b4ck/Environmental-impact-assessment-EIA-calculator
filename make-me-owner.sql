-- EIA Impact Assessor — make yourself the app owner
-- Run this once in Supabase (SQL Editor → New query → Run), AFTER supabase-setup.sql.
-- Replace your-username below with the username you sign in to the app with.
-- The owner is a moderator and is the only person who can make other people moderators.

insert into public.app_roles (user_id, role)
select id, 'owner' from auth.users where lower(email) = lower('your-username') || '@users.eia-assessor.app'
on conflict (user_id) do update set role = 'owner';

-- Check: this should list your username as owner.
select p.username, r.role from public.app_roles r join public.profiles p on p.id = r.user_id;
