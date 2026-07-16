# 🧘 SoulFlow 커뮤니티 게시판

소울매트(SoulFlow) 사용자가 오늘의 요가·명상 수련을 한 줄로 남기고 서로 응원하는 **커뮤니티 기록 게시판**입니다.
백엔드(Supabase)에 데이터가 실제로 저장되어 **새로고침하거나 다른 기기에서 접속해도 글이 그대로 남습니다.**

## 🔗 라이브 데모 (작동 링크)

👉 **https://eclectic-alfajores-c745b8.netlify.app/**

> 글을 남기고 새로고침해 보세요. 데이터가 그대로 남아 있습니다.

## ✨ 주요 기능

| 기능 | 설명 | 백엔드 필요? |
|------|------|:---:|
| 기록 남기기 | 닉네임·수련 종류·내용을 저장 | ✅ 저장(Create) |
| 목록 보기 | 모든 사람의 기록을 최신순으로 조회 | ✅ 조회(Read) |
| 검색 | 닉네임·내용으로 기록 검색 | ✅ 조회+필터 |
| 응원(🙏) | 글에 응원 +1 (백엔드 함수로만 증가) | ✅ 함수 호출 |

## 🛠 기술 스택

- **프론트엔드**: HTML + 순수 JavaScript (단일 파일, 빌드 불필요)
- **백엔드 / DB**: [Supabase](https://supabase.com) (PostgreSQL + 자동 REST API)
- **호스팅**: 화면 = [Netlify](https://www.netlify.com) / 데이터 = Supabase

## 🔒 보안 (제출 체크리스트)

- ✅ **RLS(행 수준 보안) 켬** + 정책 부여 — 공개 키만으로 남의 데이터를 마음대로 못 고침
- ✅ **백엔드 검증** — 닉네임·내용 글자 수를 DB `CHECK` 제약으로 강제 (프론트를 뚫어도 막힘)
- ✅ **응원 조작 방지** — `likes`는 `SECURITY DEFINER` 함수로만 정확히 +1
- ✅ **수정/삭제 정책 미부여** — 남의 글 수정·삭제 불가 (관리는 대시보드 로그인 본인만)
- ✅ **XSS 방어** — 사용자 입력을 화면에 그릴 때 HTML 이스케이프 처리
- ✅ **공개 키만 노출** — 브라우저에는 `publishable(anon)` 키만 사용. `secret` 키는 절대 미사용

> 💡 Supabase의 publishable(anon) 키는 **공개 전제로 설계된 키**이며, **RLS가 켜져 있을 때만** 안전합니다.
> 이 프로젝트는 RLS를 켜고 정책을 넣었기 때문에 안전합니다.

## 📁 파일 구성

| 파일 | 역할 |
|------|------|
| `index.html` | 화면(프론트엔드) — 게시판 UI + Supabase 연결 |
| `supabase_schema.sql` | 백엔드 설계 — 테이블 + RLS 정책 + 응원 함수 |
| `설계_한장.md` | 설계 지도 (제출용) |
| `제출_안내.md` | 셋업·배포 단계별 안내 + 보안 체크 + 회고 |

## 🚀 직접 실행하려면

1. [Supabase](https://supabase.com)에서 프로젝트 생성
2. SQL Editor에 `supabase_schema.sql` 전체를 붙여넣고 실행
3. Project URL과 publishable 키를 복사해 `index.html` 상단 두 줄에 입력
4. Netlify Drop 등에 `index.html`을 올려 배포

---

*소울매트(SoulFlow) · 1인 AI 기업 청사진 3단계(커뮤니티 기능)의 첫 조각*
