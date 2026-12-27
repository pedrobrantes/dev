# Politica de Seguranca

Versao em ingles: [SECURITY.md](./SECURITY.md)

## Protecoes Basicas

- Downloads remotos e instaladores devem exigir HTTPS (`curl --proto '=https' --tlsv1.2`) e verificacao SHA-256 pinada (`sha256sum`), falhando fechado se ausente ou divergente.
- Arquivos declarativos de dados/configuracao nao devem conter hooks executaveis ou comandos shell.
- Interfaces web saem sem rastreamento por padrao, com CSP estrita same-origin (`default-src 'none'; script-src 'self'; style-src 'self'; img-src 'self' data:`) e sem atributos `style=` inline.
- SVGs de terceiros sao verificados contra `<script>`, `foreignObject`, `javascript:`, handlers `on*=` e URLs externas, e renderizados apenas via `<img>`.

## Como Reportar Vulnerabilidades

Nao abra issues publicas para falhas exploraveis ou comprometimento de supply chain. Ative e use o **GitHub Private Vulnerability Reporting** na aba **Security** (`Security -> Report a vulnerability`).
