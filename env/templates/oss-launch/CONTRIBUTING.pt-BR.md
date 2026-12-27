# Contribuindo

Versao em ingles: [CONTRIBUTING.md](./CONTRIBUTING.md)

Obrigado por contribuir.

## Fluxo

1. Faca fork ou crie uma branch a partir de `main`.
2. Mantenha mudancas focadas e commits curtos com Conventional Commits (`feat:`, `fix:`, `docs:`, `ci:`, `chore:`).
3. Verifique fatos e metadados direto na fonte. Deixe claims incertos como `unknown`.
4. Para assets de terceiros (icones, fontes, midia), confirme licenca permissiva e registre origem + licenca em `site/icons/ATTRIBUTION.md`.
5. Execute as verificacoes locais antes de abrir PR:

```sh
devenv shell -- check
```

## Regras de Documentacao

- Docs primarias em ingles com pares `*.pt-BR.md` linkados no topo.
- Sem emojis em documentacao Markdown.
- Nunca diga que checagens passaram sem executa-las.
