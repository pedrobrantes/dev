# Security Policy

Portuguese version: [SECURITY.pt-BR.md](./SECURITY.pt-BR.md)

## Baseline Safeguards

- Remote downloads and artifact installers must enforce HTTPS (`curl --proto '=https' --tlsv1.2`) and pinned SHA-256 verification (`sha256sum`), failing closed on mismatch or missing checksum.
- Declarative data/config files must not embed executable install hooks or shell snippets.
- Web interfaces ship with zero tracking by default, strict same-origin CSP (`default-src 'none'; script-src 'self'; style-src 'self'; img-src 'self' data:`), and zero inline `style=` attributes.
- Third-party SVG assets are scanned for `<script>`, `foreignObject`, `javascript:`, inline event handlers (`on*=`), and external URLs, and rendered only via `<img>`.

## Reporting a Vulnerability

Do not open public issues for exploitable vulnerabilities or supply-chain compromises. Enable and use **GitHub Private Vulnerability Reporting** under the repository's **Security** tab (`Security -> Report a vulnerability`).
