---
name: ui-review
description: Use to visually review the web (how it looks, what broke, responsive, contrast, cut-off texts) after UI changes or before publishing. Takes screenshots at several widths and tabs and inspects them.
---

# Visual review of the web

For a full review without spending context, launch the `ui-reviewer` agent
(`.claude/agents/ui-reviewer.md`); this skill is the procedure it follows.

## 1. Build and capture
```bash
MSYS_NO_PATHCONV=1 flutter build web --dart-define-from-file=emailjs.json --base-href /
bash tool/ui_screenshots.sh build/ui_review es
bash tool/ui_screenshots.sh build/ui_review en   # if texts were touched
```
- `--base-href /` only for local review; to publish use `/curriculum/` (skill `build-deploy-web`).
- Widths: 390 (mobile), 768 (tablet), 1366 (laptop), 1920 (desktop). Mobile/desktop
  breakpoint in `lib/utils/breakpoints.dart` (`kDesktopBreakpoint`).
- `?tab=N` opens tab N (0 Home, 1 About me, 2 Projects, 3 Contact).
- Screenshots only show the top of each tab. For the rest (scroll, mobile menu,
  fullscreen image, form) use `flutter run -d chrome
  --dart-define-from-file=emailjs.json` and test by hand, or the browser if a tool is available.

## 2. What to check in each screenshot (Read the image)
- **Breakage**: gray/red screen (exception), yellow/black overflow bands,
  blank screen (load failure: check console).
- **Responsive**: nothing cut off or overflowing at 390; at 1366 the view matching
  the breakpoint shows; consistent margins across tabs.
- **Text**: not truncated, legible size (~12 px or more), no raw l10n keys,
  in `en` no Spanish left (except proper names).
- **Contrast**: small purple text (#9E62B9) on dark background is the weak point.
- **Images**: load (no gaps), correct proportion, not pixelated.
- **Consistency**: theme fonts (skill `flutter-ui`), title alignment, icons.

## 3. Report
Short prioritized list: `[High|Medium|Low] width/tab — problem — likely file`.
Attach absolute paths of relevant screenshots. Don't fix during the
review unless asked; tweaks are done afterwards with skill `flutter-ui`.
