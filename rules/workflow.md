# Default Development Workflow

When the user asks you to implement, build, fix, or develop anything (not just simple questions or file reads), follow this workflow automatically.

## Task Classification

Before starting, classify the task:

| Scale | Criteria | Approach |
|-------|----------|----------|
| **Trivial** | 1 file AND < 20 lines change | Do it directly. No agents needed. |
| **Small** | 1 file ≥ 20 lines, OR 2 files | Do it yourself with verify step. |
| **Medium** | 3-5 files | Design (if UI) → planner → implement → reviewer |
| **Large** | 6+ files | Design (if UI) → architect + planner → parallel implement → parallel review |

---

## Design Phase (UI/UX Pro Max + Stitch MCP)

**When to trigger**: UI/프론트엔드 작업이 포함된 Medium/Large 태스크에서 자동 실행.
**Skip condition**: 렌더링되는 UI가 변경되지 않는 작업(백엔드 전용, 로직-only 버그 수정, 순수 리팩토링)은 건너뜀 — 판단 기준은 작업 동사가 아니라 '화면에 보이는 UI가 바뀌는가'.

### Step 0: 디자인 시스템 존재 여부 확인

프로젝트 루트에 `design-system/MASTER.md`가 있는지 확인:
- **있으면** → 바로 Step 4로 이동 (재사용)
- **없으면** → Step 1부터 진행

### Step 1: 요구사항 분석 (ui-ux-pro-max skill)

`~/.claude/skills/ui-ux-pro-max/SKILL.md` 기반으로 다음 축 추출:
- 제품 유형 (SaaS / Dating / Beauty / Finance / …)
- 산업 (B2B / B2C / Luxury / Government / …)
- 타겟 사용자 및 문맥
- 스타일 키워드 (미니멀 / 플레이풀 / 럭셔리 / …)
- 스택 (Next.js / React Native / Flutter / …)
- 밀도/모드 (data-dense / content / light / dark)

불명확한 축은 합리적 기본값으로 진행하고 그 선택을 사용자에게 보고한다. 사용자가 함께 있는 대화형 세션에서만 명시적 확인을 위해 잠깐 멈춘다 (기본은 non-blocking).

### Step 2: 추론 규칙 적용

`~/.claude/skills/ui-ux-pro-max/reasoning-rules.md`를 `Read`로 로드.
제품 유형 행에서 다음 추출:
- **Recommended Pattern** (Hero+Features+CTA / Data-Dense / …)
- **Style Priority** (Primary + Secondary)
- **Color Mood**
- **Typography Mood**
- **Key Effects** (timing, hover, transition)
- **Anti-patterns** ⚠️ (절대 하지 말 것)
- **Severity** (HIGH/MEDIUM/LOW)

### Step 3: 디자인 시스템 확정

`~/.claude/skills/ui-ux-pro-max/styles.md`로 스타일 상세값 확정.

프로젝트 루트에 `design-system/MASTER.md` 생성 (`/design-system` 커맨드로 자동화 가능):
- 디자인 토큰 (color / typography / spacing / radius / shadow / animation / breakpoints)
- 모든 hex 값 + dark 변형
- WCAG AA 4.5:1 대비 검증값
- 컴포넌트 가이드
- **Anti-patterns 금기 목록**

특정 페이지 특수 규칙은 `design-system/pages/{page}.md`로 분리.

### Step 4: Stitch MCP 연동 (선택)

#### Step 4-0: Stitch MCP 연결 확인
- `claude mcp list`에서 `stitch` 확인.
- **미연결 시**: 경고 출력 후 두 선택지 제시.

```
⚠️ [Stitch MCP 미연결] AI 목업 생성을 하려면 Stitch MCP가 필요합니다.

연결:
  claude mcp add stitch \
    --transport http \
    --url "https://stitch.googleapis.com/mcp" \
    --header "X-Goog-Api-Key: YOUR_API_KEY"

API 키: https://stitch.withgoogle.com
```

선택지:
1. Stitch 연결 후 목업 생성
2. Stitch 없이 디자인 토큰 기반으로 바로 구현 (MASTER가 이미 구체적이라 가능)

**기본 동작 (non-blocking)**: 미연결 시 기본값은 선택지 2(Stitch 없이 바로 구현)로 진행하고 그 선택을 사용자에게 보고한다. 사용자가 함께 있는 대화형 세션에서만 명시적 확인을 위해 잠깐 멈춘다.

#### Stitch 연결된 경우에만 (Step 4-1 ~ 4-3):
미연결 시 이 하위 단계를 건너뛰고 Step 5로 바로 진행한다.

#### Step 4-1: 구체적 프롬프트 생성
MASTER의 토큰을 **그대로 프롬프트에 주입**한다. 모호한 표현 금지.

❌ Bad: "Dark SaaS dashboard"
✅ Good:
```
Dashboard UI, Glassmorphism + Flat Design style,
primary #0066CC, neutral #F9FAFB/#111827,
Inter font with Bold 600 headings,
8pt spacing rhythm, 200ms subtle hover,
sidebar navigation with data-dense KPI cards,
WCAG AA compliant
```

#### Step 4-2: 섹션 분할 생성
타임아웃 방지 — 한 프롬프트에 모두 X. 섹션별로:
1. Header + Navigation
2. Hero / KPI section
3. Main content / Data table
4. Footer / Modal

#### Step 4-3: edit_screens로 미세 조정
색상·간격은 토큰 기반이므로 Stitch 결과 후 `edit_screens`로 토큰 정합성만 맞춤.

### Step 5: Design → Code Handoff

구현 에이전트/코드 작성자에게 전달:

**참조 순서:**
1. `design-system/MASTER.md` (전역)
2. `design-system/pages/{page}.md` (있으면 override)
3. Stitch 스크린 (있으면 시각 참조)

**구현 규칙:**
- 색상은 **반드시 디자인 토큰 변수** 사용 (raw hex 금지)
- 시맨틱 색상 용도 맞게 (error는 error, success는 success)
- 다크모드 대응 필수 시 light/dark 토큰 쌍
- 이모지를 구조 아이콘으로 쓰지 말 것 (Lucide/Heroicons)
- 터치 타겟 ≥44pt 보장

### Step 6: 전달 전 검증 (필수)

> 이 게이트는 훅으로 강제되지 않으며 Claude가 `/design-audit` 실행으로 직접 이행한다.

**심각도 매핑**: reasoning-rules HIGH ⇒ 게이트 CRITICAL, MEDIUM ⇒ WARNING, LOW ⇒ INFO.

구현 완료 후 `/design-audit` 실행 (또는 `~/.claude/skills/ui-ux-pro-max/ux-guidelines.md` 수동 체크):
- CRITICAL 접근성 항목 모두 통과
- 터치 타겟 ≥44pt 모두 통과
- 명암비 AA 모두 통과
- 이모지 아이콘 0개
- Raw hex 0개

CRITICAL 미통과 시 작업 완료 처리/커밋/핸드오프 금지 (수정 후 재검증).

---

## Trivial / Small Tasks
Just do it. Run build/test after. No ceremony needed.
- UI 변경이 있으면 `design-system/MASTER.md`가 있으면 반드시 참조.
- 1~2개 파일 수정이라도 토큰 사용 강제.

## Medium Tasks (3-5 files)

1. **Design** (UI 포함 시):
   - `design-system/MASTER.md` 없으면 `/design-system`으로 생성
   - 있으면 재사용 + 필요 시 page override 추가
   - Stitch 연결 시 구체적 프롬프트로 목업 생성
2. **Plan**: Spawn `planner` agent (디자인 토큰 + 페이지 컨텍스트 포함)
3. **Implement**: MASTER 토큰 100% 준수
4. **Verify**: build + lint + test + **`/design-audit`**
5. **Review**: Spawn `code-reviewer` agent
6. CRITICAL/WARNING 수정 후 재검증

## Large Tasks (6+ files)

### Phase 0: Design (UI 포함 시)
- `/design-system` 실행 → MASTER.md + page overrides
- 기본값으로 진행하고 생성한 디자인 시스템을 사용자에게 보고한다. 사용자가 함께 있는 대화형 세션에서만 명시적 승인을 위해 잠깐 멈춘다 (기본은 non-blocking).
- Stitch 연결 시 전체 화면 흐름 목업

### Phase 1: Analysis (PARALLEL)
Spawn in ONE message:
- `architect` agent (MASTER 디자인 시스템 참조)
- `planner` agent (MASTER 디자인 시스템 참조)

### Phase 2: Implement
- Independent components → parallel agents with `isolation: "worktree"`
- Dependent components → sequential (types → logic → UI)
- UI 컴포넌트는 **반드시 MASTER 토큰 사용**

### Phase 3: Verify (PARALLEL)
Run in ONE message: build + lint + test + **`/design-audit`**

### Phase 4: Review (PARALLEL)
Spawn in ONE message:
- `code-reviewer` agent
- `security-reviewer` agent

CRITICAL/WARNING 수정 후 재검증.

---

## Always

- **Design First**: UI 작업은 `design-system/MASTER.md`가 소스 오브 트루스. 없으면 먼저 만든다.
- **Parallelize independent work**: Use multiple Agent/Bash calls in a single message
- **Verify after changes**: Build + test + design-audit (UI 수정 시)
- **Review substantial changes**: Spawn reviewer agent(s) for 3+ file changes (Medium 이상)
- **Track complex work**: Use TaskCreate/TaskUpdate for large tasks
- **Use worktree isolation**: When parallel agents modify different files
- **Use design tokens**: MASTER.md가 있으면 raw hex 0개. 시맨틱 토큰만.
- **Anti-pattern 존중**: MASTER.md의 금기 목록은 추론 규칙에서 나온 것. 무시 금지.
