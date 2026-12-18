# Guia de revisão

- Cite arquivo e linha como evidência de cada achado; sem evidência, não comente.
- Ignore o que o CI já cobre (prettier, eslint, typecheck, testes, commitlint).
- Foque em: isolamento por usuário/workspace, queries parametrizadas, regras de plano, migrations reversíveis e comportamento de erro (classes de `infra/errors.ts`).
- No máximo 5 nits por revisão.
