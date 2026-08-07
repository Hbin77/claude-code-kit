# 40 UI Styles — Reference

각 스타일: **언제 쓰는가 / 컬러 특성 / 효과 / 타이포 / 조합 가이드 / 안티패턴**.

## 기본 (Foundational)

### 1. Minimalism & Swiss Style
- **When**: SaaS, 정부, 디자인 시스템, 포트폴리오 (정보 중심)
- **Color**: 고대비 흑백 + 한 개의 강조색
- **Typography**: Sans-serif (Helvetica/Inter), 엄격한 스케일
- **Effects**: 그림자 최소, transition 150–200ms
- **Combine with**: Accessible & Ethical
- **Anti**: 과도한 장식, 3D, 네온

### 2. Neumorphism (Soft UI)
- **When**: 헬스케어, 멘탈헬스, 고령자, 감성 앱
- **Color**: 매우 소프트한 파스텔 + 같은 hue의 밝음/어둠 쌍
- **Effects**: 이중 그림자 (inset + outset), soft press
- **Typography**: Rounded sans (Nunito, SF Pro Rounded)
- **Combine with**: Accessible & Ethical (명암비 주의 필수)
- **Anti**: 고대비 요구 시, 네온, 복잡한 대시보드

### 3. Glassmorphism
- **When**: 항공·호텔·모던 SaaS·스마트홈, 배경 이미지 위 레이어
- **Color**: 반투명 흰색/검정 + backdrop-blur
- **Effects**: `backdrop-filter: blur(16–24px)`, 얇은 1px 보더, 내부 그림자
- **Typography**: Sans-serif modern
- **Combine with**: Minimalism, Aurora UI
- **Anti**: 낮은 명암비 배경, 데이터 밀집 대시보드 (가독성 훼손)

### 4. Brutalism / Neubrutalism
- **When**: 크리에이티브 에이전시, 독립 브랜드, 저항적 브랜딩
- **Color**: 원색 (빨강·파랑·노랑) 또는 흑백 고대비
- **Effects**: 투박한 보더 (2–4px 검정), 오프셋 그림자, 기계적 프레스
- **Typography**: Bold sans, monospace 혼합
- **Combine with**: Motion-Driven
- **Anti**: 기업 신뢰성 필요한 금융/의료

### 5. 3D & Hyperrealism
- **When**: 게임, 자동차, 건축, 제품 쇼케이스
- **Effects**: WebGL, 실시간 그림자, 물리 기반 렌더
- **Anti**: 모바일 저사양, 접근성 우선 제품

### 6. Vibrant & Block-based
- **When**: 이커머스, 엔터테인먼트, 데이팅, 구독 박스
- **Color**: 고채도 복수 컬러 + 블록 레이아웃
- **Effects**: 카드 호버 lift 200ms, scale (1.02–1.05)
- **Typography**: Bold + Modern
- **Combine with**: Motion-Driven, Bento Box

### 7. Dark Mode (OLED)
- **When**: 금융 대시보드, 스트리밍 (음악/영상), 개발자 툴
- **Color**: #000000 또는 #0A0A0A + 탈포화 밝은 음
- **Typography**: 화이트 또는 95% opacity
- **Effects**: 저명도 그림자 + 글로우 악센트
- **Anti**: 역색 (pure white on pure black), 텍스트 opacity 너무 낮음

### 8. Accessible & Ethical
- **When**: 정부, 고령자, 헬스케어, 공공 서비스
- **Standards**: WCAG AAA, 대형 텍스트 (18px+), 명확한 포커스 링 2–4px (권장 3px)
- **Color**: 고대비 (7:1+), 색만으로 의미 전달 금지
- **Always combine with**: 다른 스타일의 기본층으로

### 9. Claymorphism
- **When**: 교육, 아동, 반려동물, E-learning
- **Color**: 파스텔 + 포근한 배경
- **Effects**: 입체적 부드러운 그림자, "점토" 질감, 통통한 모서리 (radius 16–24px)
- **Typography**: Rounded, Friendly

### 10. Aurora UI
- **When**: 여행·웨딩·뷰티·전기차
- **Color**: 그라디언트 (오로라처럼 흐르는 다중 색)
- **Effects**: 동적 배경, 느린 color shift

## 랜딩 페이지 특화 (11–18)

### 11. Hero-Centric Design
- 큰 히어로 섹션, 단일 CTA, 큰 시각
- 뷰티, 레스토랑, 럭셔리 브랜드에 적합

### 12. Conversion-Optimized
- 소셜 프루프, 가격, 긴급성 강조
- 보험, 구독 박스

### 13. Feature-Rich Showcase
- 다단 섹션, 기능 그리드
- SaaS, 이커머스

### 14. Minimal & Direct
- 한 메시지 집중, 단일 메시지 랜딩
- 정부, 공공 서비스

### 15. Social Proof-Focused
- 리뷰·통계·로고 병풍
- 헬스케어, 교육

### 16. Interactive Product Demo
- 시뮬레이터, 영상 임베드
- SaaS, AI 플랫폼

### 17. Trust & Authority
- 자격증·수상·규제 준수 표시
- 법률, 금융, 의료

### 18. Storytelling-Driven
- 긴 스크롤, 챕터 구조
- 크리에이티브, 럭셔리, 여행

## 대시보드 특화 (19–23)

### 19. Data-Dense Dashboard
- 한 화면 다량 정보, 필터, 테이블
- 애널리틱스, 금융

### 20. Real-Time Monitoring
- 라이브 업데이트, 상태 펄스
- 로지스틱스, 스마트홈

### 21. Drill-Down Analytics
- 계층 탐색, 확대/축소
- BI 툴

### 22. Heat Map (Dashboard)
- 쿨→핫 그라디언트
- 애널리틱스

### 23. Financial Dashboard
- 빨강/녹색 알러트 + 신뢰 블루
- 거래, 뱅킹

## 동시대/실험적 (24–40)

### 24. Bento Box Grid (Apple-style)
- 모듈 그리드, 크기 다양
- 크리에이터 이코노미, 소셜

### 25. Y2K Aesthetic
- 메탈릭, 이리데센트, 레트로
- Gen Z 타겟

### 26. Cyberpunk UI
- 네온, 터미널 미학, 글리치
- NFT/Web3, 게이밍

### 27. Spatial UI / VisionOS
- 깊이, 몰입형 글래스
- XR, VR, AR

### 28. Voice-First Multimodal
- 대화형, 음성 피드백 표시
- AI 어시스턴트

### 29. 3D Product Preview
- 인터랙티브 커머스
- 자동차, 가구, 럭셔리

### 30. Bauhaus
- 기하학적, 구성주의
- 디자인 스튜디오, 박물관

### 31. Minimalist Monochrome
- 모바일 에디토리얼
- 매거진, 블로그

### 32. Motion-Driven
- 스크롤/커서 기반 애니메이션 중심
- 크리에이티브, 포트폴리오

### 33. Liquid Glass
- 글래스모피즘 + 크로매틱 애버레이션 + 플루이드 애니메이션
- 럭셔리, 프리미엄 브랜드

### 34. Soft UI Evolution
- 뉴모피즘의 진화형 (더 가벼움)
- 커뮤니티, 뷰티, 웰빙

### 35. AI-Native UI
- 스트리밍 텍스트, 타이핑 인디케이터, 컨텍스트 버블
- AI 제품

### 36. Organic Biophilic
- 자연 모티프 (잎·물결), 어스톤
- 농업, 꽃집, 비영리

### 37. Retro-Futurism
- 80s SF, 네온 그리드, synthwave
- 게이밍, 엔터테인먼트

### 38. Swiss Modernism 2.0
- 미니멀리즘 + 에디토리얼 타이포
- 매거진, 블로그

### 39. Flat Design
- 그림자 없음, 2D, 간결
- 로지스틱스, 재무, 생산성

### 40. Micro-interactions
- 작은 애니메이션의 축적
- 생산성, 학습 앱

## 조합 패턴 (Style Stacking)

**Base + Accent 조합:**
- `Minimalism + Flat` → SaaS 기본
- `Glassmorphism + Motion-Driven` → 모던 SaaS
- `Dark OLED + Data-Dense` → 금융 대시보드
- `Soft UI + Aurora UI` → 뷰티/웨딩
- `Vibrant Block + Motion-Driven` → 데이팅/엔터
- `Claymorphism + Vibrant Block` → 교육/아동
- `Trust & Authority + Minimalism` → 법률/금융/의료
- `Liquid Glass + Glassmorphism` → 럭셔리
- `Brutalism + Motion-Driven` → 크리에이티브 에이전시

## 스타일 간 금기 조합

❌ Glassmorphism + Brutalism (컨셉 충돌)
❌ Neumorphism + 데이터 대시보드 (가독성 낮음)
❌ 3D Hyperrealism + 모바일 저사양 (성능)
❌ Dark Mode + 의료/고령자 기본 (접근성 이슈)
❌ Neumorphism/저대비 스타일 + 의료·고령자 (대비 7:1 미확보 — 정보 요소 금지, 비정보성 장식만 허용)
❌ AI Purple/Pink 그라디언트 + 금융/법률/의료 (신뢰 훼손)
❌ 한 계층에 Filled + Outline 아이콘 혼용
❌ Vibrant Block + Liquid Glass (럭셔리 감각 파괴)

## 컬러 무드 팔레트 빠른 참조

| Mood | Primary | Accent | Neutral |
|------|---------|--------|---------|
| Trust | #0066CC, #1E3A5F | #FFD700 gold ⚠️ | #F9FAFB / #111827 |
| Health | #0077B6 medical blue | #10B981 green | #F8FAFC / #0F172A |
| Luxury | #000000, #1A1A1A | #D4AF37, #FFD700 ⚠️ | #FFFFFF / pure |
| Dating/Romance | #FF6B6B ⚠️, #FF4D8F | #FCD34D sunshine | warm grey |
| Dating/Korean-diff | #14B8A6 mint ⚠️, #A78BFA lavender | #FCD34D | #6B7280 / #F9FAFB |
| Energetic/Fitness | #FF6B35 orange | #000 dark bg | — |
| Calm/Wellness | #FFD6E0 pink, #D4F1F4 sky | #FFD700 ⚠️ | cream |
| Tech/SaaS | #6366F1 indigo (but NOT for finance) | — | slate |
| Creative | any bold | any bold | black/white |
| Earth/Biophilic | #4A7C23 earth green, #8B6F47 brown | #FBBF24 sun | #FFFBEB |

**⚠️ 흰색 텍스트 대비 미달 컬러 — 배경/그래픽 전용, 텍스트에는 아래 text-safe 짝을 쓸 것** (WCAG relative-luminance로 검증한 흰색 텍스트 대비):

| 원본 (배경/그래픽 전용) | 흰색 텍스트 대비 | Text-safe 짝 (텍스트용) | 검증 대비 |
|------------------------|-----------------|------------------------|----------|
| Coral #FF6B6B | 2.78:1 ❌ | **#C53030** | 5.47:1 ✅ |
| Mint #14B8A6 | 2.49:1 ❌ | **#0F766E** | 5.47:1 ✅ |
| Gold #FFD700 | 1.40:1 ❌ | **#A16207** | 4.92:1 ✅ |

이 세 컬러(#FF6B6B, #14B8A6, #FFD700)는 흰색 텍스트 대비가 스킬 자체 기준(4.5:1)에 미달한다. 큰 면적 배경·아이콘·그래픽 강조에는 그대로 쓰되, **그 위에 얹는 텍스트나 텍스트로 쓰는 전경색**은 text-safe 짝으로 대체한다.

## 타이포그래피 페어링 (12 pairings)

| Persona | Heading | Body | Mono |
|---------|---------|------|------|
| Professional SaaS | Inter / Manrope | Inter | JetBrains Mono |
| Luxury Editorial | Playfair Display / DM Serif | Inter | — |
| Friendly Playful | Fredoka / Quicksand | Nunito | — |
| Modern Tech | Space Grotesk / Geist | Geist | Geist Mono |
| Korean Modern | Pretendard | Pretendard | D2Coding |
| Japanese | Noto Serif JP / Shippori Mincho | Noto Sans JP | — |
| Chinese SC | Noto Serif SC | Noto Sans SC | — |
| Editorial/News | PT Serif / Lora | Source Sans 3 | — |
| Monospace-only | JetBrains Mono | JetBrains Mono | JetBrains Mono |
| Neo-Brutalist | Space Grotesk / Archivo Black | Inter | — |
| Wellness/Calm | Spectral / Frank Ruhl | Nunito | — |
| Gaming/Bold | Orbitron / Rajdhani | Inter | — |

## 애니메이션 시간 가이드

| 용도 | Duration | Easing |
|------|----------|--------|
| Hover 시작 | 150–200ms | ease-out |
| Hover 종료 | 100–150ms (60–70%) | ease-in |
| Modal 진입 | 250–300ms | spring / ease-out |
| Modal 종료 | 150–200ms | ease-in |
| Page transition | 300–400ms | ease-in-out |
| Luxury reveal | 400–600ms | slow ease-out + parallax |
| Micro-interaction | 100–150ms | ease-out |
| Loading skeleton | 1200–1500ms loop | linear |
| Match/Success 축하 | 400–800ms + haptic | spring overshoot |
| Data pulse | 1000–2000ms loop | ease-in-out |

## 그림자 토큰 가이드

```css
/* Standard elevation system */
--shadow-xs: 0 1px 2px rgba(0,0,0,0.05);
--shadow-sm: 0 1px 3px rgba(0,0,0,0.1), 0 1px 2px rgba(0,0,0,0.06);
--shadow-md: 0 4px 6px rgba(0,0,0,0.07), 0 2px 4px rgba(0,0,0,0.06);
--shadow-lg: 0 10px 15px rgba(0,0,0,0.1), 0 4px 6px rgba(0,0,0,0.05);
--shadow-xl: 0 20px 25px rgba(0,0,0,0.1), 0 10px 10px rgba(0,0,0,0.04);

/* Neumorphism */
--shadow-neu: 10px 10px 20px #bebebe, -10px -10px 20px #ffffff;
--shadow-neu-inset: inset 5px 5px 10px #bebebe, inset -5px -5px 10px #ffffff;

/* Glassmorphism */
--shadow-glass: 0 8px 32px rgba(31,38,135,0.15);
backdrop-filter: blur(16px);
border: 1px solid rgba(255,255,255,0.2);

/* Brutalism */
--shadow-brutal: 6px 6px 0 #000;  /* hard offset, no blur */
```
