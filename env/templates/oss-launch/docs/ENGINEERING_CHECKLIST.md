# Generic Engineering, Security, and Debugging Checklist

Portuguese version: [ENGINEERING_CHECKLIST.pt-BR.md](./ENGINEERING_CHECKLIST.pt-BR.md)

Language-agnostic lessons distilled across shipping static web apps, CLIs, Nix flakes, and open-source registries.

## Security & Audit

- **Fail-closed remote installs**: never execute or install downloaded artifacts without HTTPS (`curl --proto '=https' --tlsv1.2`) and pinned SHA-256 verification (`sha256sum`).
- **Strict CSP (`default-src 'none'`)**: never emit `style="..."` HTML attributes or `setAttribute("style", ...)`; enforce with automated CI grep checks. Keep dynamic CSS mutations strictly in JS CSSOM (`el.style.prop = val`).
- **Third-party SVG hygiene**: scan for `<script>`, `foreignObject`, `javascript:`, `on*=`, and external URLs; check `viewBox` aspect ratios (banners vs square icons); record licenses in `ATTRIBUTION.md`; render via `<img>`.
- **Declarative registries**: disallow executable hooks or shell snippets in manifest files. Keep uncertain claims marked `unknown`, never `no`.
- **Sponsorship separation**: never couple paid placements to organic ranking, factual claims, or security badges.

## Frontend & CSS Reliability

- **Overlay CSS inheritance**: define font tokens, `font-family`, `a`, `::selection`, and `:focus-visible` on `:root` and `html, body` — never solely on an inner layout wrapper — so drawers, modals, and floating bars mounted outside the wrapper inherit cleanly.
- **No double scrollbars**: toggle `overflow: hidden` on BOTH `html` and `body` when modals/drawers open. Inside centered modals, set `overflow: hidden` on the modal shell, `flex-shrink: 0` on the header, and `overflow: auto; min-height: 0` on the inner content wrapper.
- **Close-animation race guard**: store and `clearTimeout` close-animation timers before reopening overlays so rapid close+reopen does not hide the new window or unlock scroll.
- **Contrast inside dark surfaces in light mode**: never reuse page-ground foreground colors (dark ink on light paper) inside dark canvas plates, icons, or CRT screens — use a dedicated surface-foreground token.
- **Explicit `:disabled` styling**: style disabled buttons visibly with `cursor: not-allowed` and muted contrast.
- **Accessible custom dropdowns**: prefer `role="listbox"` buttons over unstylable native OS popups when strict visual consistency matters; preserve keyboard navigation (`ArrowUp`/`ArrowDown`/`Enter`/`Space`/`Escape`).
- **Idle-zero animations**: drive canvas/SVG loops via `IntersectionObserver`, `visibilitychange`, and `prefers-reduced-motion`, stopping `requestAnimationFrame` once motion settles.

## Nix, WSL2 & Tooling Speed

- **Skip slow WSL2 `/mnt/*` mounts**: exclude `/mnt/*` directories by default during `PATH` scans in CLI tools (provide an explicit opt-in env flag when needed).
- **Local `cachix.enable = false;`**: suppress non-trusted-user warnings cleanly in `devenv.nix` when the local account is not in Nix `trusted-users`.
- **Local HTTP checks behind proxies**: pass `--noproxy 127.0.0.1` to `curl` for local server checks.
- **Verify upstream facts at the source**: confirm package/PR history via official APIs (e.g. GitHub API) instead of relying solely on web-search summaries.
- **Safe Markdown formatting**: wrap nested triple-backtick code examples inside four-backtick fences so rendered docs never break.
