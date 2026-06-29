-- SQL Schema to be run in Supabase SQL Editor
-- This version drops old tables to ensure a clean start

-- 0. Clean old tables
drop table if exists tafsir;
drop table if exists ayahs;
drop table if exists surahs;

-- 1. Surahs Table
create table surahs (
  id integer primary key,
  name_arabic text not null,
  name_english text not null,
  revelation_place text,
  verses_count integer
);

-- 2. Ayahs Table
create table ayahs (
  id serial primary key,
  surah_id integer references surahs(id),
  ayah_number integer not null,
  text_arabic text not null,
  text_english text not null,
  text_simple text
);

-- 3. Tafsir Table
create table tafsir (
  id serial primary key,
  surah_id integer references surahs(id),
  ayah_number integer not null,
  text text not null
);

-- Enable RLS for Security (Optional but good, here we disable it for simplicity in development)
alter table surahs disable row level security;
alter table ayahs disable row level security;
alter table tafsir disable row level security;

-- Indexing for search performance
create index idx_ayahs_text_arabic on ayahs using gin (to_tsvector('arabic', text_arabic));
create index idx_ayahs_text_english on ayahs using gin (to_tsvector('english', text_english));
