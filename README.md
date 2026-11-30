# G O K U L

Before and after transformation prompt library.

- `index.html` is the whole website: public page at `/`, admin panel at `/#admin`.
- `setup.sql` creates the Supabase tables, image storage and security rules. Run it once in the Supabase SQL editor.

## Setup
1. Create a Supabase project and run `setup.sql`.
2. Authentication → Users → add a user with email `gokul@gokul.admin` and password `2003@gokul-admin`.
3. In the SQL editor run `insert into admins values ('<that user id>');`
4. Open `index.html`, paste your Supabase URL and anon key into the two constants at the top of the script.
5. Turn on GitHub Pages: Settings → Pages → Deploy from a branch → `main` / root.

Do not put your Supabase service-role key in this repository. The anon key is meant to be public.
