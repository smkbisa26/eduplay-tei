-- =========================================================================
-- 1. BUAT TABEL MASTER & TRANSAKSI EDUPLAY
-- =========================================================================

-- Master Kelas
create table if not exists classes (
  id text primary key,
  name text not null unique,
  created_at timestamp with time zone default timezone('utc'::text, now()) not null
);

-- Master Mata Pelajaran
create table if not exists subjects (
  id text primary key,
  code text,
  name text not null,
  class_id text references classes(id) on delete cascade not null,
  color_theme text default 'from-indigo-500 to-purple-600',
  icon text default '📘',
  created_at timestamp with time zone default timezone('utc'::text, now()) not null
);

-- Master Siswa
create table if not exists students (
  id text primary key,
  nis text not null unique,
  full_name text not null,
  class_id text references classes(id) on delete set null,
  pin text default '1234',
  created_at timestamp with time zone default timezone('utc'::text, now()) not null
);

-- Bank Soal (Menampung HTML + Gambar Base64 dari Word .docx)
create table if not exists questions (
  id text primary key,
  subject_id text references subjects(id) on delete cascade not null,
  number integer not null,
  type text not null check (type in ('PG', 'PGK', 'BENAR_SALAH', 'MENJODOHKAN', 'ISIAN_SINGKAT')),
  question_html text not null,
  options jsonb default '[]'::jsonb,
  answer_key jsonb not null,
  created_at timestamp with time zone default timezone('utc'::text, now()) not null
);

-- Riwayat Latihan Siswa (Unlimited Attempts)
create table if not exists practice_attempts (
  id text primary key,
  student_id text references students(id) on delete cascade not null,
  subject_id text references subjects(id) on delete cascade not null,
  score integer not null,
  correct_count integer not null,
  total_questions integer not null,
  created_at timestamp with time zone default timezone('utc'::text, now()) not null
);

-- =========================================================================
-- 2. AKTIFKAN ROW LEVEL SECURITY (RLS) & POLICY AKSES
-- =========================================================================
alter table classes enable row level security;
alter table subjects enable row level security;
alter table students enable row level security;
alter table questions enable row level security;
alter table practice_attempts enable row level security;

create policy "Public access classes" on classes for all using (true) with check (true);
create policy "Public access subjects" on subjects for all using (true) with check (true);
create policy "Public access students" on students for all using (true) with check (true);
create policy "Public access questions" on questions for all using (true) with check (true);
create policy "Public access attempts" on practice_attempts for all using (true) with check (true);

-- =========================================================================
-- 3. DATA AWAL (SEED DATA) AGAR LANGSUNG BISA DITES
-- =========================================================================
insert into classes (id, name) values
  ('c1', 'X TEI'),
  ('c2', 'XI TEI')
on conflict (id) do nothing;

insert into subjects (id, code, name, class_id, color_theme, icon) values
  ('s1', 'DTEI', 'Dasar-dasar TEI', 'c1', 'from-indigo-500 to-purple-600', '⚡'),
  ('s2', 'INF', 'Informatika', 'c1', 'from-cyan-500 to-blue-600', '💻'),
  ('s3', 'KKA', 'Koding & KA (KKA)', 'c1', 'from-amber-500 to-orange-600', '🤖'),
  ('s4', 'KK-TEI', 'Konsentrasi Keahlian TEI', 'c2', 'from-emerald-500 to-teal-600', '🔌')
on conflict (id) do nothing;

insert into students (id, nis, full_name, class_id, pin) values
  ('st1', '1001', 'Andi Pratama', 'c1', '1234'),
  ('st2', '1002', 'Budi Santoso', 'c2', '1234'),
  ('st3', '1003', 'Citra Lestari', 'c1', '1234')
on conflict (id) do nothing;