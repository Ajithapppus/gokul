create table settings (
  id int primary key default 1 check (id = 1),
  brand text default 'G O K U L',
  headline text default 'Discover the Art of Transformation',
  description text default 'Explore creative before-and-after transformations and discover the prompts behind every visual.',
  updated_at timestamptz default now()
);
insert into settings default values;

create table transformations (
  id uuid primary key default gen_random_uuid(),
  before_url text, after_url text, prompt text default '',
  display_order int default 0,
  created_at timestamptz default now(), updated_at timestamptz default now()
);
create table admins (user_id uuid primary key references auth.users on delete cascade);

create function is_admin() returns boolean language sql security definer stable as
$$ select exists (select 1 from admins where user_id = auth.uid()) $$;

create function touch() returns trigger language plpgsql as
$$ begin new.updated_at = now(); return new; end $$;
create trigger t1 before update on transformations for each row execute function touch();
create trigger t2 before update on settings for each row execute function touch();

create function max_five() returns trigger language plpgsql as
$$ begin if (select count(*) from transformations) >= 5 then raise exception 'Maximum 5 transformations'; end if; return new; end $$;
create trigger t3 before insert on transformations for each row execute function max_five();

alter table settings enable row level security;
alter table transformations enable row level security;
alter table admins enable row level security;

create policy "public read" on settings for select using (true);
create policy "admin write" on settings for update using (is_admin());
create policy "public read" on transformations for select using (true);
create policy "admin write" on transformations for all using (is_admin()) with check (is_admin());
create policy "self read" on admins for select using (user_id = auth.uid());

insert into storage.buckets (id, name, public) values ('images', 'images', true);
create policy "public read images" on storage.objects for select using (bucket_id = 'images');
create policy "admin upload images" on storage.objects for insert with check (bucket_id = 'images' and is_admin());
create policy "admin update images" on storage.objects for update using (bucket_id = 'images' and is_admin());
create policy "admin delete images" on storage.objects for delete using (bucket_id = 'images' and is_admin());
