# Checklist Generico de Engenharia, Seguranca e Depuracao

Versao em ingles: [ENGINEERING_CHECKLIST.md](./ENGINEERING_CHECKLIST.md)

Licoes agnosticas de linguagem consolidadas ao publicar sites estaticos, CLIs, flakes Nix e registries open source.

## Seguranca e Auditoria

- **Instalacoes remotas fail-closed**: nunca execute ou instale artefatos baixados sem HTTPS (`curl --proto '=https' --tlsv1.2`) e SHA-256 pinado (`sha256sum`).
- **CSP estrita (`default-src 'none'`)**: nunca gere `style="..."` em HTML ou `setAttribute("style", ...)`; garanta via grep no CI. Alteracoes dinamicas em JS ficam apenas em CSSOM (`el.style.prop = val`).
- **Higiene de SVGs de terceiros**: procure `<script>`, `foreignObject`, `javascript:`, `on*=` e URLs externas; verifique proporcao do `viewBox` (banner vs icone quadrado); registre licenca em `ATTRIBUTION.md`; exiba via `<img>`.
- **Registries declarativos**: proiba hooks executaveis ou shell em manifests. Claims incertos ficam como `unknown`, nunca `no`.
- **Separacao de patrocinio**: nunca vincule pagamento a ranking organico, fatos ou selos de seguranca.

## Frontend e Confiabilidade de CSS

- **Heranca CSS em overlays**: defina tokens de fonte, `font-family`, `a`, `::selection` e `:focus-visible` em `:root` e `html, body` — nunca apenas num wrapper interno — para drawers, modais e barras externas herdarem tudo.
- **Sem barra de rolagem dupla**: alterne `overflow: hidden` em `html` e `body` quando abrir overlays. Em modais centralizados, use `overflow: hidden` no container, `flex-shrink: 0` no cabecalho e `overflow: auto; min-height: 0` no wrapper interno.
- **Race em animacao de fechamento**: armazene e limpe (`clearTimeout`) timers de fechamento antes de reabrir overlays rapidamente.
- **Contraste em superficies escuras no modo claro**: nunca reutilize tinta de fundo claro dentro de placas/icones/telas escuras — use token dedicado de primeiro plano da placa.
- **Estado `:disabled` explicito**: diferencie botoes desabilitados visualmente com `cursor: not-allowed` e contraste suave.
- **Dropdowns acessiveis**: prefira botoes `role="listbox"` quando precisar de estilo consistente entre SOs, preservando teclado (`ArrowUp`/`ArrowDown`/`Enter`/`Space`/`Escape`).
- **Animacoes com 0% de CPU em repouso**: controle loops via `IntersectionObserver`, `visibilitychange` e `prefers-reduced-motion`, parando `requestAnimationFrame` quando estabilizar.

## Nix, WSL2 e Velocidade de Tooling

- **Pule `/mnt/*` no WSL2**: ignore diretorios `/mnt/*` por padrao ao varrer `PATH` em CLIs (com flag opt-in quando necessario).
- **`cachix.enable = false;` local**: evita ruido em `devenv.nix` quando o usuario nao esta em `trusted-users` do Nix.
- **Testes HTTP locais sob proxy**: passe `--noproxy 127.0.0.1` ao `curl`.
- **Verifique fatos externos na fonte**: confira status de pacotes/PRs direto nas APIs oficiais (ex.: GitHub API) em vez de resumos de busca.
- **Markdown seguro**: envolva blocos que contem tres crases internas com quatro crases externas.
