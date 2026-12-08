-- DATABASE SD NEGERI 2 KASUGENGAN KIDUL
-- Jalankan seluruh isi file ini di Supabase > SQL Editor > New query.
create extension if not exists pgcrypto;

create table if not exists public.teachers (
  id uuid primary key default gen_random_uuid(),
  nip text unique,
  name text not null,
  gender text check (gender in ('Laki-laki','Perempuan')),
  position text,
  subject text,
  phone text,
  status text default 'Aktif' check (status in ('Aktif','Tidak Aktif')),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.school_classes (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  grade text check (grade in ('1','2','3','4','5','6')),
  academic_year text,
  homeroom_teacher_id uuid references public.teachers(id) on delete set null,
  room text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.students (
  id uuid primary key default gen_random_uuid(),
  nis text unique,
  nisn text unique,
  name text not null,
  gender text check (gender in ('Laki-laki','Perempuan')),
  birth_place text,
  birth_date date,
  class_id uuid references public.school_classes(id) on delete set null,
  address text,
  parent_name text,
  phone text,
  status text default 'Aktif' check (status in ('Aktif','Lulus','Pindah','Tidak Aktif')),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create index if not exists students_class_id_idx on public.students(class_id);
create index if not exists students_name_idx on public.students(name);
create index if not exists teachers_name_idx on public.teachers(name);

-- Aktifkan Row Level Security. Hanya pengguna yang sudah login yang dapat mengakses.
alter table public.teachers enable row level security;
alter table public.school_classes enable row level security;
alter table public.students enable row level security;

drop policy if exists "Authenticated users manage teachers" on public.teachers;
create policy "Authenticated users manage teachers" on public.teachers
for all to authenticated using (true) with check (true);

drop policy if exists "Authenticated users manage classes" on public.school_classes;
create policy "Authenticated users manage classes" on public.school_classes
for all to authenticated using (true) with check (true);

drop policy if exists "Authenticated users manage students" on public.students;
create policy "Authenticated users manage students" on public.students
for all to authenticated using (true) with check (true);

-- Catatan: kebijakan awal ini memberi akses kelola penuh kepada SEMUA akun terautentikasi.
-- Untuk produksi dengan banyak akun, batasi menggunakan tabel profil/role dan kebijakan per peran.


-- QR token unik untuk identitas absensi (bukan NIS/NISN).
alter table public.students add column if not exists qr_token text;
update public.students set qr_token = encode(gen_random_bytes(16), 'hex') where qr_token is null;
alter table public.students alter column qr_token set default encode(gen_random_bytes(16), 'hex');
create unique index if not exists students_qr_token_uidx on public.students(qr_token);

-- Satu catatan per siswa per tanggal. Scan ulang memperbarui waktu scan hari itu.
create table if not exists public.attendance (
  id uuid primary key default gen_random_uuid(),
  student_id uuid not null references public.students(id) on delete cascade,
  attendance_date date not null default current_date,
  attendance_time timestamptz not null default now(),
  status text not null default 'Hadir'
    check (status in ('Hadir','Izin','Sakit','Alpa')),
  notes text,
  created_at timestamptz not null default now(),
  unique(student_id, attendance_date)
);
create index if not exists attendance_date_idx on public.attendance(attendance_date);
create index if not exists attendance_student_idx on public.attendance(student_id);

alter table public.attendance enable row level security;
drop policy if exists "Authenticated users manage attendance" on public.attendance;
create policy "Authenticated users manage attendance" on public.attendance
for all to authenticated using (true) with check (true);
