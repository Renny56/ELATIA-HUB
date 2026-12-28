create table messages(id uuid primary key default gen_random_uuid(),member_id uuid not null references members,reason text not null,body text not null,date date,time text,venue text,sent_at timestamptz default now());
alter table messages enable row level security;
create policy adm on messages for all using(is_admin()) with check(is_admin());
create policy own on messages for select using(member_id=my_id());
grant select,insert,update,delete on messages to authenticated;
