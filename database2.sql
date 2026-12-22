alter table public.profiles add column show_18 boolean not null default false;
grant update(show_18) on public.profiles to authenticated;
drop policy c on public.posts;
create policy c on public.posts for select to authenticated using(user_id=auth.uid() or public.is_admin() or (status='tayang' and (not is_18 or exists(select 1 from public.profiles where id=auth.uid() and show_18))));
