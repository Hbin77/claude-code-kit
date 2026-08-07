# 산업별 디자인 추론 규칙 (49 rules)

각 규칙 형식:
```
{Product Type} → {Pattern} / {Style} / {Color Mood} / {Typography} / {Effects} / {Anti-patterns} / {Severity}
```

## Tech & SaaS

| # | Product | Pattern | Style | Color | Typo | Effects | Anti-patterns | Sev |
|---|---------|---------|-------|-------|------|---------|--------------|-----|
| 1 | SaaS (General) | Hero + Features + CTA | Glassmorphism + Flat | Trust blue + Accent | Professional + Hierarchy | Subtle hover 200–250ms | Excessive animation, Dark-mode default | HIGH |
| 2 | Micro SaaS | Hero-Centric + Trust | Motion-Driven + Vibrant Block | Bold primaries | Modern + Energetic | Scroll-triggered + Parallax | Static, No video, Poor mobile | HIGH |
| 3 | Productivity Tool | Interactive Demo + Feature-Rich | Flat + Micro-interactions | Clear hierarchy + Functional | Clean + Efficient | Quick actions 150ms | Complex onboarding, Slow perf | HIGH |
| 4 | Design System/Component Library | Feature-Rich + Docs | Minimalism + Accessible | Clean hierarchy + Code-like | Monospace + Clear | Code copy animations | Poor docs, No live preview | HIGH |
| 5 | AI/Chatbot Platform | Interactive Demo + Minimal | AI-Native + Minimalism | Neutral + AI Purple (#6366F1) | Modern + Clear | Streaming text + Typing indicators | Heavy chrome, Slow feedback | HIGH |
| 6 | Remote Work/Collab | Feature-Rich + Real-Time | Soft UI + Minimalism | Calm Blue + Neutral grey | Clean + Readable | Presence indicators, Notification badges | Cluttered, No presence | HIGH |

## Financial & Fintech

| # | Product | Pattern | Style | Color | Typo | Effects | Anti-patterns | Sev |
|---|---------|---------|-------|-------|------|---------|--------------|-----|
| 7 | Financial Dashboard | Data-Dense Dashboard | Dark Mode (OLED) + Data-Dense | Dark bg + Red/Green alerts + Trust blue | Clear + Readable | Real-time number anim, Alert pulse | Light-mode default, Slow rendering | HIGH |
| 8 | Fintech/Crypto | Trust & Authority | Minimalism + Accessible | Navy + Trust Blue + Gold | Professional + Trustworthy | Smooth state transitions, Number anim | Playful, Unclear fees, AI purple gradients | HIGH |
| 9 | Insurance | Conversion + Trust | Trust & Authority + Flat | Trust Blue (#0066CC) + Green | Clear + Professional | Quote calculator anim | Confusing pricing, No trust signals, AI purple | HIGH |
| 10 | Banking | Trust & Authority + Feature | Minimalism + Accessible | Navy (#0A1628) + Trust Blue + Gold | Professional + Trustworthy | Smooth numbers, Security indicators | Playful, Poor security UX, AI purple | HIGH |

**Finance 공통 금기**: AI purple/pink 그라디언트 (#6366F1, #EC4899 류) — 신뢰성 훼손.

## Healthcare & Wellness

| # | Product | Pattern | Style | Color | Typo | Effects | Anti-patterns | Sev |
|---|---------|---------|-------|-------|------|---------|--------------|-----|
| 11 | Healthcare App | Social Proof-Focused | Flat + Soft accents (고대비 우선) | Calm blue + Health green | Readable + Large (16px+) | Soft shadows, Smooth press 150ms | Neon, Motion-heavy, AI purple, 저대비 Neumorphism | HIGH |
| 12 | Mental Health | Social Proof-Focused | Flat + Soft accents (고대비 우선) | Calm Pastels + Trust | Calming + Readable | Soft press, Breathing anim | Bright neon, Motion overload, 저대비 Neumorphism | HIGH |
| 13 | Senior Care | Trust & Authority + Accessible | Accessible + Flat (고대비 우선) | Calm Blue + Warm neutrals + Large text | Large + Clear (18px+) | Large touch targets | Small text, Complex nav, AI purple, 저대비 Soft UI | HIGH |
| 14 | Medical Clinic | Trust & Authority + Conversion | Accessible + Minimalism | Medical Blue (#0077B6) + Trust White | Professional + Readable | Online booking flow | Outdated, Confusing booking, AI purple | HIGH |
| 15 | Pharmacy | Conversion + Trust | Flat + Accessible | Pharmacy Green + Trust Blue + White | Clear + Functional | Prescription upload, Refill reminders | Confusing, Privacy concerns, AI purple | HIGH |

**Healthcare/Senior 공통 제약**: 의료·정신건강·고령자 제품은 대비 7:1을 우선한다. Neumorphism/Soft UI의 저대비 이중 그림자는 정보 전달 요소에 쓰지 말 것 — 대비 7:1을 확보할 수 있는 **비정보성 장식**에만 제한적으로 허용.

## E-commerce & Retail

| # | Product | Pattern | Style | Color | Typo | Effects | Anti-patterns | Sev |
|---|---------|---------|-------|-------|------|---------|--------------|-----|
| 16 | E-commerce (General) | Feature-Rich Showcase | Vibrant & Block | Brand + Success green | Engaging + Clear | Card hover lift 200ms, Scale | Flat w/o depth, Text-heavy | HIGH |
| 17 | E-commerce Luxury | Feature-Rich Showcase | Liquid Glass + Glassmorphism | Premium + Minimal accent | Elegant + Refined | Chromatic aberration, Fluid 400–600ms | Vibrant Block, Playful colors | HIGH |
| 18 | Subscription Box | Feature-Rich + Conversion | Vibrant + Motion-Driven | Brand + Excitement | Engaging + Clear | Unboxing reveal, Carousel | Confusing pricing, No unboxing preview | HIGH |
| 19 | Luxury/Premium Brand | Storytelling + Feature-Rich | Liquid Glass + Glassmorphism | Black + Gold (#FFD700) + White | Elegant + Refined | Slow parallax, Premium reveals 400–600ms | Cheap visuals, Fast anim | HIGH |
| 20 | Marketplace (P2P) | Feature-Rich + Social Proof | Vibrant Block + Flat | Trust + Category + Success green | Modern + Engaging | Review star anim, Listing hover | Low trust signals, Confusing layout | HIGH |
| 21 | Digital Products | Feature-Rich + Conversion | Vibrant + Motion-Driven | Product + Brand + Success green | Modern + Clear | Product preview, Instant delivery anim | No preview, Slow delivery | HIGH |

## Dating & Social (주목: UNIT 앱 해당)

| # | Product | Pattern | Style | Color | Typo | Effects | Anti-patterns | Sev |
|---|---------|---------|-------|-------|------|---------|--------------|-----|
| 22 | Social Media App | Feature-Rich Showcase | Vibrant Block + Motion-Driven | Vibrant + Engagement | Modern + Bold | Large scroll anim, Icon anim | Heavy skeuomorphism, A11y ignored | MEDIUM |
| 23 | **Dating App** | **Social Proof + Feature-Rich** | **Vibrant Block + Motion-Driven** | **Warm + Romantic (Pink/Red gradients) — 아래 컬러 우선순위 참조** | **Modern + Friendly** | **Profile swipe, Match animations** | **Generic profiles, No safety features, 차별화 없는 Tinder 클론 핑크** | **HIGH** |
| 24 | Creator Economy | Social Proof + Feature-Rich | Vibrant Block + Bento Box | Vibrant + Brand | Modern + Bold | Engagement counter, Profile reveals | Generic layout, Hidden earnings | MEDIUM |
| 25 | Membership/Community | Social Proof + Conversion | Vibrant Block + Soft UI | Community + Engagement | Friendly + Engaging | Member counter, Benefit reveals | Hidden benefits, No community proof | HIGH |

**Dating 컬러 우선순위 (모순 해소):**
- **글로벌 기본** = Pink/Red 그라디언트 (Warm + Romantic).
- **한국 시장 / 차별화 전략** 시 = 민트·라벤더 우선 (기존 Pink 탈피).
- 안티패턴 "차별화 없는 Tinder 클론 핑크"는 Pink 자체를 금지하는 게 아니라 **차별화 전략 없이 관성적으로 Tinder를 복제한 핑크**를 금지하는 것이다. → 글로벌 기본값으로 Pink를 의도적으로 선택하는 것은 허용.

**Dating/Social 추가 규칙:**
- **must_have**: 프로필 카드, 매칭 애니메이션, 안전 기능 (신고/차단), 딥링크
- **if_college_audience**: 학과/학번 등 인증 요소 전면 배치
- **if_korean_market**: 카카오 로그인 우선, 핑크 대신 민트/라벤더 고려 (차별화)
- **if_credit_economy**: 투명한 크레딧 표시, 구매·소모 피드백 애니메이션

## Services

| # | Product | Pattern | Style | Color | Typo | Effects | Anti-patterns | Sev |
|---|---------|---------|-------|-------|------|---------|--------------|-----|
| 26 | Beauty/Spa/Wellness | Hero-Centric + Social Proof | Soft UI + Neumorphism | Soft pastels (Pink Sage Cream) + Gold | Elegant + Calming | Soft shadows 200–300ms | Neon, Harsh anim, Dark mode | HIGH |
| 27 | Restaurant/Food | Hero-Centric + Conversion | Vibrant Block + Motion-Driven | Warm (Orange Red Brown) | Appetizing + Clear | Food image reveal, Menu hover | Low-quality imagery, Outdated hours | HIGH |
| 28 | Fitness/Gym | Feature-Rich + Data | Vibrant Block + Dark OLED | Energetic Orange (#FF6B35) + Dark bg | Bold + Motivational | Progress ring, Achievement unlocks | Static, No gamification | HIGH |
| 29 | Hotel/Hospitality | Hero-Centric + Social Proof | Liquid Glass + Minimalism | Warm neutrals + Gold (#D4AF37) | Elegant + Welcoming | Room gallery, Amenity reveals | Poor photos, Complex booking | HIGH |
| 30 | Legal Services | Trust + Minimal | Trust & Authority + Minimalism | Navy Blue (#1E3A5F) + Gold + White | Professional + Authoritative | Practice area reveal | Outdated, Hidden credentials, AI purple | HIGH |
| 31 | Home Services | Conversion + Trust | Flat + Trust | Trust Blue + Safety Orange + Grey | Professional + Clear | Emergency contact highlight | Hidden contact, No certs | HIGH |

## Content & Media

| # | Product | Pattern | Style | Color | Typo | Effects | Anti-patterns | Sev |
|---|---------|---------|-------|-------|------|---------|--------------|-----|
| 32 | Podcast Platform | Storytelling + Feature-Rich | Dark OLED + Minimalism | Dark + Audio waveform accents | Modern + Clear | Waveform viz, Episode transitions | Poor audio player, Cluttered | HIGH |
| 33 | Music Streaming | Feature-Rich Showcase | Dark OLED + Vibrant Block | Dark (#121212) + Album art colors | Modern + Bold | Waveform, Playlist anim | Cluttered, Poor player | HIGH |
| 34 | Video Streaming/OTT | Hero-Centric + Feature-Rich | Dark OLED + Motion-Driven | Dark bg + Poster + Brand accent | Bold + Engaging | Video anim, Carousel (parallax) | Static, Slow player | HIGH |
| 35 | News/Media | Hero-Centric + Feature-Rich | Minimalism + Flat | Brand + High contrast | Clear + Readable | Breaking badge, Article reveal | Cluttered, Slow loading | HIGH |
| 36 | Magazine/Blog | Storytelling + Hero-Centric | Swiss Modernism 2.0 + Motion-Driven | Editorial + Brand + White | Editorial + Elegant | Article transitions | Poor typo, Slow loading | HIGH |

## Travel & Lifestyle

| # | Product | Pattern | Style | Color | Typo | Effects | Anti-patterns | Sev |
|---|---------|---------|-------|-------|------|---------|--------------|-----|
| 37 | Travel/Tourism | Storytelling + Hero | Aurora UI + Motion-Driven | Vibrant destination + Sky Blue | Inspirational + Engaging | Destination parallax | Generic photos, Complex booking | HIGH |
| 38 | Wedding/Event Planning | Storytelling + Social Proof | Soft UI + Aurora UI | Soft Pink (#FFD6E0) + Gold + Cream | Elegant + Romantic | Gallery reveals, Timeline | Generic templates, No portfolio | HIGH |
| 39 | Airline | Conversion + Feature-Rich | Minimalism + Glassmorphism | Sky Blue + Brand + Trust | Clear + Professional | Flight search, Boarding pass reveals | Complex booking, Poor mobile | HIGH |

## Creative & Portfolio

| # | Product | Pattern | Style | Color | Typo | Effects | Anti-patterns | Sev |
|---|---------|---------|-------|-------|------|---------|--------------|-----|
| 40 | Creative Agency | Storytelling-Driven | Brutalism + Motion-Driven | Bold primaries + Artistic | Bold + Expressive | CRT scanlines, Neon glow, Glitch | Corporate minimalism, Hidden portfolio | HIGH |
| 41 | Portfolio/Personal | Storytelling-Driven | Motion-Driven + Minimalism | Brand + Artistic | Expressive + Variable | Parallax 3–5 layers | Corporate templates, Generic | MEDIUM |
| 42 | Photography Studio | Storytelling + Hero | Motion-Driven + Minimalism | Black + White + Minimal accent | Elegant + Minimal | Full-bleed gallery | Heavy text, Poor showcase | HIGH |
| 43 | Marketing Agency | Storytelling + Feature-Rich | Brutalism + Motion-Driven | Bold brand + Creative freedom | Bold + Expressive | Portfolio reveals, Results anim | Boring, Hidden work | HIGH |

## Education & Gaming

| # | Product | Pattern | Style | Color | Typo | Effects | Anti-patterns | Sev |
|---|---------|---------|-------|-------|------|---------|--------------|-----|
| 44 | Educational App | Feature-Rich Showcase | Claymorphism + Micro-interactions | Playful + Clear hierarchy | Friendly + Engaging | Soft press 200ms, Fluffy elements | Dark modes, Complex jargon | MEDIUM |
| 45 | Gaming | Feature-Rich Showcase | 3D Hyperrealism + Retro-Futurism | Vibrant + Neon + Immersive | Bold + Impactful | WebGL 3D, Glitch | Minimalist, Static assets | HIGH |
| 46 | Online Course/E-learning | Feature-Rich + Social Proof | Claymorphism + Vibrant Block | Vibrant learning + Progress green | Friendly + Engaging | Progress bar, Certificate reveals | Boring, No gamification | HIGH |

## Logistics & Real Estate

| # | Product | Pattern | Style | Color | Typo | Effects | Anti-patterns | Sev |
|---|---------|---------|-------|-------|------|---------|--------------|-----|
| 47 | Real Estate | Hero-Centric + Feature-Rich | Glassmorphism + Minimalism | Trust Blue + Gold + White | Professional + Confident | 3D tour zoom, Map hover | Poor photos, No tours | HIGH |
| 48 | Job Board/Recruitment | Conversion + Feature-Rich | Flat + Minimalism | Prof Blue + Success Green | Clear + Professional | Search/filter anim | Outdated forms, Hidden filters | HIGH |
| 49 | Logistics/Delivery | Feature-Rich + Real-Time | Minimalism + Flat | Blue (#2563EB) + Orange + Green | Clear + Functional | Real-time tracking, Status pulse | Static tracking, No map, AI purple | HIGH |

## 의사결정 트리 (요약)

```
요청 들어옴
  ├─ 신뢰성 중요한가? (금융·의료·법률·정부)
  │   → Trust & Authority + Minimalism/Accessible
  │   → Navy/Trust-Blue + Gold
  │   → ANTI: AI purple/pink, playful, bright neon
  │
  ├─ 콘텐츠/미디어 중심인가? (스트리밍·매거진·블로그)
  │   → Dark OLED (미디어) 또는 Swiss Modernism (블로그)
  │   → 콘텐츠 영역 최대화, chrome 최소화
  │
  ├─ 감성/럭셔리인가? (뷰티·패션 럭셔리·웨딩·호텔)
  │   → Soft UI / Liquid Glass / Aurora UI
  │   → 파스텔 + Gold 악센트
  │   → 애니메이션 400–600ms (느린 프리미엄)
  │
  ├─ 엔터테인먼트/게임/데이팅인가?
  │   → Vibrant Block + Motion-Driven
  │   → Warm/Pink/Neon
  │   → 빠른 마이크로 인터랙션 150–200ms
  │   → 안전/신고 기능 필수 (데이팅)
  │
  ├─ 생산성/데이터 대시보드인가?
  │   → Flat + Glassmorphism (밝은 SaaS) 또는 Data-Dense Dark (금융)
  │   → Functional + Clear 타이포
  │
  └─ 교육/어린이 대상인가?
      → Claymorphism + Vibrant Block
      → Playful colors + Friendly typo
      → 게이미피케이션 요소
```

## UNIT 앱 (과팅·소개팅) 적용 예시

**입력**: 대학생 대상 과팅+소개팅 앱, 카카오 로그인, 크레딧 경제, 한국 시장

**추론**:
- Base: #23 Dating App (HIGH)
- Modifiers: #25 Membership/Community (크레딧/구독) + 대학생 타겟

**MASTER 디자인 시스템:**
```yaml
product_type: Dating + Community App (College-focused)
recommended_pattern: Profile Cards + Swipe + Social Proof + Real-time Chat
style_priority: Vibrant & Block + Soft UI Evolution (대학생 감성, 가벼움)
color_mood:
  primary: Mint (#14B8A6) 또는 Coral (#FF6B6B) — 기존 Pink 탈피로 차별화 (배경/그래픽 전용 — 텍스트에는 text-safe 쌍 #0F766E / #C53030 사용, styles.md 팔레트 참조)
  secondary: Lavender (#A78BFA)
  accent: Sunshine Yellow (#FCD34D) — 크레딧/보상
  neutral: Warm Grey (#6B7280 / #F9FAFB)
typography_mood: Modern + Friendly (Pretendard 또는 Spoqa Han Sans Neo)
key_effects:
  - Card swipe with spring physics (0.95 scale on press)
  - Match animation 400ms (confetti + haptic)
  - Credit balance pulse when consumed
  - Chat bubble slide-in 200ms
decision_rules:
  if_sunjeong_tab: Focus on group matching (과팅) — room cards
  if_sunsal_tab: Focus on swipe (소개팅) — full-bleed cards
  if_kakao_login: Bring own brand tokens for auth CTA
  if_credit_action: Show balance before/after with animation
anti_patterns:
  - Generic Tinder-clone pink (차별화 실패)
  - Dark mode default (감성 충돌)
  - Hidden credit cost (신뢰 훼손)
  - No safety features (신고/차단 필수)
  - Emoji as structural icons (이모지 대신 Lucide)
severity: HIGH
```
