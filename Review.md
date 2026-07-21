# AIFFEL Campus Code Peer Review Template

## 기본 정보

| 항목 | 내용 |
|------|------|
| 코더 | 김만영 |
| 리뷰어 | 양진형 |
| 저장소 | `yj78615-blip/soulflow-community` |

---

## PRT (Peer Review Template)

### 1. 주어진 문제를 해결하는 완성된 코드가 제출되었나요?

- 문제에서 요구하는 기능이 정상적으로 작동하는지
- 해당 조건을 만족하는 부분의 코드 및 결과물을 근거로 첨부

| 평가 | 비고 |
|------|------|
| [o] 통과 | 기능 요구는 모두 충족. 다만 방어 로직에 결함 존재 |

**근거**
- 라이브 데모 접속 가능: `https://eclectic-alfajores-c745b8.netlify.app/`
- 요구 기능 4종 구현 완료 — `index.html` 200~274줄 (`loadPosts`, `submitPost`, `likePost`)
- 새로고침·다른 세션 데이터 보존이라는 과제 핵심 조건은 Supabase Postgres 저장으로 충족 — `supabase_schema.sql` 9~22줄

**결함(감점은 아니나 실서비스 수준에서 문제)**
- `increment_like`가 존재하지 않는 id에도 조용히 성공 — `supabase_schema.sql` 61~70줄. `UPDATE ... WHERE`는 매치 실패 시 에러가 아니다.
- 검색어에 PostgREST 필터 특수문자(`,`, `(`, `)`, `%`)가 들어가면 쿼리 왜곡 — `index.html` 208줄.
- 100개 초과 글은 노출 불가 (`.limit(100)` 하드코딩) — `index.html` 204줄.
- 좋아요 스팸 방지 없음. 한 사람이 무한 +1 가능.

---

### 2. 핵심적이거나 복잡하고 이해하기 어려운 부분에 작성된 설명을 보고 해당 코드가 잘 이해되었나요?

- 해당 코드 블록에 docstring/annotation/markdown이 달려 있는지 확인
- 해당 코드가 무슨 기능을 하는지, 왜 그렇게 짜여진 건지, 작동 메커니즘이 뭔지 기술
- 주석을 보고 코드 이해가 잘 되었는지 확인
- 잘 작성되었다고 생각되는 부분을 근거로 첨부합니다.

| 평가 | 비고 |
|------|------|
| [o] 통과 | SQL 주석은 훌륭, JS 주석은 얕음 — 편중 있음 |

**잘 된 곳**
- `supabase_schema.sql` 전체가 사실상 교육 문서 수준. RLS·CHECK·SECURITY DEFINER를 왜 이렇게 짰는지 각 블록에 이유 명시 — 29~31줄, 45~52줄, 58~66줄. **이 파일이 이 프로젝트의 하이라이트.**
- `esc()` 함수에 "XSS 방지" 목적 주석 — `index.html` 192~197줄.
- `SUPABASE_ANON_KEY` 주변 주석에 "왜 공개해도 되는가 + service_role은 금지"를 명시 — `index.html` 153~161줄.

**부족한 곳**
- 프론트 JS의 나머지 로직(`loadPosts`, `submitPost`, `likePost`)은 사실상 주석이 없음.
- 낙관적 UI 업데이트처럼 판단이 들어간 지점(`index.html` 271~273줄)에 "왜 DB 응답 대신 화면만 +1 하는지" 근거가 없다.
- `.or()` 문자열 보간의 위험성에 대한 인지가 코드/주석 어디에도 없음.

주석 밀도가 SQL 100%, JS 30% 정도로 극단적. 통과는 되나 균형은 부족.

---

### 3. 에러가 난 부분을 디버깅하여 "문제를 해결한 기록"을 남겼나요? 또는 "새로운 시도 및 추가 실험"을 해봤나요?

- 문제 원인 및 해결 과정을 잘 기록하였는지 확인
- 문제에서 요구하는 조건에 더해 추가적으로 수행한 나만의 시도, 실험이 기록되어 있는지 확인
- 잘 작성되었다고 생각되는 부분을 캡쳐해 근거로 첨부합니다.

| 평가 | 비고 |
|------|------|
| [x] 미통과 | 기록물 자체가 없음 |

**근거**
- 저장소 어디에도 "무엇이 안 되어서 어떻게 고쳤다"는 기록이 없음.
- `Review.md`의 "코드 개선 내역"은 템플릿 그대로 비어 있음(원본 83~85줄).
- 과제 조건을 넘는 추가 실험(정렬 옵션, 태그, 이미지, 페이지네이션 등) 시도 흔적 없음.
- `제출_안내.md`의 회고는 "예상 vs 실제" 항목을 언급하지만, **실제 예측과 결과의 대조 기록은 없음** — 88~90줄.

이 항목은 냉정히 **X**. AIFFEL PRT 3번은 "기록"을 근거로 요구하는데, 코드 완성도와 별개로 기록물 자체가 없다.

---

### 4. 회고를 잘 작성했나요?

- 프로젝트 결과물에 대해 배운점과 아쉬운점, 느낀점 등이 상세히 기록되어 있나요?
- 딥러닝 모델의 경우, 인풋이 들어가 최종적으로 아웃풋이 나오기까지의 전체 흐름을 도식화하여 모델 아키텍처에 대한 이해를 돕고 있는지 확인

| 평가 | 비고 |
|------|------|
| [△] 부분 통과 | 형식은 있으나 개인화 부족(초안 상태) |

**근거**
- 회고가 존재 — `제출_안내.md` 81~92줄. 손님/주방 비유, 404 vs 500, AI에게 물어볼 질문 등 항목별 답변 있음.
- **다만 문서 상단에 "제출용 초안 — 내 말로 다듬어 쓰세요"라고 명시** — 81줄. 즉 이 상태 그대로면 **템플릿 초안**이지 "본인의 회고"가 아님.
- 배운 점·아쉬운 점·다음에 시도할 것 같은 개인적 층위가 얕다. 문제 인식은 있으나 "내가 겪은" 서사가 부재.
- 딥러닝 프로젝트가 아니므로 아키텍처 도식 요구는 해당 없음. 대신 `설계_한장.md` 26~29줄의 요청 흐름 다이어그램이 그 역할을 대체 — 이 부분은 훌륭.

형식은 있으나 개인화가 부족해 완전 통과는 어려움.

---

### 5. 코드가 간결하고 효율적인가요?

- 파이썬 스타일 가이드 (PEP8)를 준수하였는지 확인
- 코드 중복을 최소화하고 범용적으로 사용할 수 있도록 모듈화(함수화) 했는지
- 잘 작성되었다고 생각되는 부분을 근거로 첨부

| 평가 | 비고 |
|------|------|
| [o] 통과 | 이 프로젝트는 Python이 아니므로 PEP8은 해당 없음. 일반 원칙 기준으로 통과 |

**근거**
- 언어 구성: HTML/JS/SQL. **PEP8 기준은 이 저장소에 적용 불가.**
- 대신 일반 원칙(간결성·중복 제거·모듈화) 기준:
  - 단일 HTML 288줄, DOM 헬퍼 `$` 축약(`index.html` 174줄), `esc()`·`timeAgo()`·`loadPosts()`·`submitPost()`·`likePost()`로 관심사 분리.
  - 중복 없음. 과잉 추상화도 없음.
  - CSS 변수(`--brand`, `--bg` 등)로 색상 토큰화 — `index.html` 12~20줄.

**비효율 지점**
- `likePost`가 DOM textContent를 정규식으로 파싱해 숫자 복원 — `index.html` 272줄. `data-likes` 속성이나 RPC 반환값으로 대체하는 게 자연스러움.
- `loadPosts()`가 매번 전체 HTML을 문자열 조립 후 `innerHTML` 교체. 100건이면 무해하나 페이지네이션 도입 시 재검토 필요.

규모에 맞는 최소한의 코드. 과잉 설계 없음. 통과.

---

## 총평

| 항목 | 판정 |
|------|------|
| 1. 완성 | O |
| 2. 설명 | O (SQL 편중) |
| 3. 디버깅·실험 기록 | **X** |
| 4. 회고 | △ (초안 상태) |
| 5. 간결·효율 | O |

**결과: 5개 중 3.5개 통과.** 코드 결과물은 준수하지만 **"과정의 기록"(3번·4번)에서 감점.** AIFFEL PRT의 절반은 "무엇을 만들었나"가 아니라 "어떻게 만들었나를 남겼나"를 본다는 점을 감안하면, 이 저장소는 결과 프리젠테이션에 치우쳐 있고 학습 과정의 흔적은 얇음.

---

## 참고 링크 및 코드 개선

### 참고한 링크

| 링크 | 설명 |
|------|------|
| https://supabase.com/docs/guides/database/postgres/row-level-security | RLS + `with check` 규칙 검증 |
| https://postgrest.org/en/stable/references/api/tables_views.html#horizontal-filtering | `.or()` 필터 문법 및 인젝션 표면 확인 |
| https://www.postgresql.org/docs/current/functions-matching.html#FUNCTIONS-LIKE | `ilike`의 `%`·`_` 와일드카드 이스케이프 |

### 코드 개선 내역 (수정 우선순위 순)

**① `increment_like` — 존재 검증 + 새 값 반환**

```sql
create or replace function public.increment_like(post_id uuid)
returns integer                       -- void → integer
language plpgsql
security definer
set search_path = public
as $$
declare new_likes integer;
begin
  update public.posts set likes = likes + 1
   where id = post_id
   returning likes into new_likes;
  if not found then raise exception 'post not found'; end if;
  return new_likes;
end $$;
```

프론트 `index.html` 267~274줄의 낙관적 +1도 함께 폐기:

```js
const { data: newLikes, error } = await db.rpc("increment_like", { post_id: id });
if (error) { alert("응원 실패: " + error.message); return; }
btn.textContent = "🙏 응원 " + newLikes;
```

→ PRT 1번의 결함 2개(id 검증 부재 + 표시값 어긋남)를 동시 해결.

**② 검색어 필터 인젝션 방어 — `index.html` 208줄**

```js
const k = keyword.trim().replace(/[%_,()\\]/g, "\\$&");
query = query.or(`nickname.ilike.%${k}%,message.ilike.%${k}%`);
```

`%`·`_`·`,`·`(`·`)`·`\`만 이스케이프하면 필터 인젝션과 와일드카드 오작동 둘 다 차단.

**③ 좋아요 중복 방지 (익명 환경의 현실적 최선)**

```js
const LIKED = "sf_liked";
const liked = new Set(JSON.parse(localStorage.getItem(LIKED) || "[]"));
// 렌더 시 liked.has(p.id)이면 버튼 disabled
// 성공 후 liked.add(id); localStorage.setItem(LIKED, JSON.stringify([...liked]));
```

서버 강제는 아니지만 UX상 스팸 억제로 충분. 서버 강제가 필요하면 익명이 아니라 auth를 붙여야 함.
