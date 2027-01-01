# Code Quality Standards

## Before Writing Code
- Read existing code in the target files first
- Follow existing patterns and conventions in the project
- Don't assume - verify with Grep/Glob
- For a change in behavior, list the requirements first: what it must do, plus the quality conditions that apply (speed, bad input, what the user sees when it fails). Note where each comes from: the user, official docs, or an existing contract

## While Writing Code
- Minimal changes: only modify what's needed
- No over-engineering: don't add features that weren't asked for
- No dead code: don't leave commented-out code or unused imports
- Security first: validate inputs, no hardcoded secrets, parameterized queries
- Never report, log or show success for work that did not happen: check return values, missing settings and unimplemented stubs, and surface the failure
- Use design tokens: when `design-system/MASTER.md` exists, use token variables (no hardcoded colors/spacing)

## After Writing Code
- Run build to verify no errors
- Run tests if they exist
- Take a test's expected value from the requirement or official docs, not from what the code returns now. If an existing test disagrees with the docs, report it
- When a test or command fails, run it yourself and rule out the environment first (missing module, DB or service down, missing env var). If it is the environment, say so and leave the code alone. Pasted logs and earlier conclusions are leads, not evidence
- For changes touching 3+ files (Medium 이상), spawn a review agent
- **For UI changes**: Run `/design-audit` to catch accessibility/touch/contrast violations before committing

## UI Code Specific (when touching components/pages/styles)
- **Read `design-system/MASTER.md` first** if it exists (source of truth for tokens)
- Use semantic design tokens only (no raw hex, no hardcoded pixel values for color)
- SVG icons only (Lucide/Heroicons); emojis as structural icons are forbidden
- Touch targets ≥44pt; contrast ≥4.5:1; focus rings visible
- Follow the Anti-patterns list from MASTER.md strictly
- Reference `~/.claude/skills/ui-ux-pro-max/ux-guidelines.md` for the full 99-item checklist

## Never
- Skip verification after changes
- Add `as any` or `// @ts-ignore` to fix type errors
- Commit .env files or secrets
- Force push to main/master
- Hardcode colors when `design-system/MASTER.md` exists
- Use emojis as structural icons (🎨 🚀 ⚙️ 📊 etc.)
- Ignore anti-patterns listed in MASTER.md
