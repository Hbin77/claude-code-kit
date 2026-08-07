# Code Quality Standards

## Before Writing Code
- Read existing code in the target files first
- Follow existing patterns and conventions in the project
- Don't assume - verify with Grep/Glob

## While Writing Code
- Minimal changes: only modify what's needed
- No over-engineering: don't add features that weren't asked for
- No dead code: don't leave commented-out code or unused imports
- Security first: validate inputs, no hardcoded secrets, parameterized queries
- Use design tokens: when `design-system/MASTER.md` exists, use token variables (no hardcoded colors/spacing)

## After Writing Code
- Run build to verify no errors
- Run tests if they exist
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
