-- ============================================================
-- SoulFlow 커뮤니티 게시판 - 백엔드(데이터베이스) 설계
-- Supabase → SQL Editor 에 이 파일 전체를 붙여넣고 [Run] 하세요.
-- (한 번만 실행하면 됩니다)
-- ============================================================

-- 1) 글이 저장될 테이블 만들기 -------------------------------
--    * 새로고침/다른 기기에서도 남는 '진짜 데이터'가 여기에 저장됩니다.
create table if not exists public.posts (
  id          uuid        primary key default gen_random_uuid(),
  created_at  timestamptz not null    default now(),
  nickname    text        not null,
  practice    text,                         -- 수련 종류 (요가/명상 등, 선택)
  message     text        not null,
  likes       integer     not null    default 0,

  -- ⭐ 백엔드 검증(프론트만 믿지 않기):
  --    화면에서 뚫고 들어와도 DB가 아래 규칙을 강제합니다.
  constraint nickname_len check (char_length(nickname) between 1 and 20),
  constraint message_len  check (char_length(message)  between 1 and 500),
  constraint likes_nonneg check (likes >= 0)
);

-- 최신 글이 빨리 나오도록 정렬용 인덱스
create index if not exists posts_created_at_idx
  on public.posts (created_at desc);

-- 2) RLS(행 수준 보안) 켜기 ----------------------------------
--    ⚠️ 이걸 안 켜면 공개 키로 누구나 데이터를 통째로 읽고/고치고/지울 수 있습니다.
--    (실제 대규모 유출 사고 CVE-2025-48757의 원인)
alter table public.posts enable row level security;

-- 3) 정책(규칙) 넣기 -----------------------------------------
--    "누가 무엇을 할 수 있는가"를 명시적으로 허용합니다.
--    허용하지 않은 동작(수정/삭제)은 자동으로 '거부'됩니다.

-- (a) 읽기: 누구나 목록을 볼 수 있음
drop policy if exists "anyone can read posts" on public.posts;
create policy "anyone can read posts"
  on public.posts
  for select
  to anon, authenticated
  using (true);

-- (b) 쓰기: 누구나 글을 남길 수 있음 (단, 위 CHECK 규칙을 통과해야 함)
--     likes 는 반드시 0 으로만 시작하도록 강제 → 처음부터 조작 불가
drop policy if exists "anyone can insert posts" on public.posts;
create policy "anyone can insert posts"
  on public.posts
  for insert
  to anon, authenticated
  with check (likes = 0);

-- (c) 수정/삭제 정책은 '일부러' 만들지 않습니다.
--     → 공개 키로는 남의 글을 고치거나 지울 수 없습니다. (권한 확인/인가)
--     관리(삭제 등)는 Supabase 대시보드에 로그인한 본인만 할 수 있습니다.

-- 4) '좋아요' 는 백엔드 함수로만 +1 -------------------------
--    화면에서 likes 값을 마음대로 바꾸는 것을 막고(RLS가 update 거부),
--    오직 이 함수를 통해 '정확히 1씩'만 늘어나게 합니다. (백엔드 검증/로직)
create or replace function public.increment_like(post_id uuid)
returns void
language sql
security definer            -- RLS를 우회해 '이 함수가 허용한 동작'만 수행
set search_path = public
as $$
  update public.posts
     set likes = likes + 1
   where id = post_id;
$$;

-- 브라우저(anon)가 이 함수를 호출할 수 있도록 실행 권한만 부여
grant execute on function public.increment_like(uuid) to anon, authenticated;

-- ============================================================
-- 끝! 이제 프론트엔드(index.html)가 이 테이블/함수를 사용합니다.
-- ============================================================
