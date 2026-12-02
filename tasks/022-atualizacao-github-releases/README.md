# 022 — Distribuição por GitHub Releases e atualização dentro do app

| | |
|---|---|
| **Status** | em andamento |
| **Fase** | Transversal ([roadmap](../../docs/05-roadmap.md)): não depende de nenhuma fase e pode entrar a qualquer momento |
| **Requisitos** | RNF-07 (novo; entra em `docs/02-requisitos.md` com esta task) |
| **Depende de** | 012 (backup; a tela de Ajustes e o `showProgressDialog`) |
| **Wireframe** | [docs/design/wireframes/Ajustes.dc.html](../../docs/design/wireframes/Ajustes.dc.html) (seção "Sobre" ganha a versão real e "Procurar atualização"; diálogo de atualização a desenhar em `prototypes/`) |

## Objetivo

O app não vai para a Play Store. O usuário final (uma pessoa só) instala o APK uma vez, a partir de um link, e depois as novas versões chegam sozinhas: o app avisa "Nova versão disponível", baixa o APK do GitHub Releases e abre o instalador do Android. Os dados locais são mantidos.

> **Ponto de partida para quem for implementar:** [plan.md](plan.md). O plano ainda tem decisões abertas (ver "Perguntas abertas"); resolva-as antes de passar a task para `planejada`.

## Escopo

- **Assinatura de release:** keystore própria, `android/key.properties` fora do git, `build.gradle.kts` assinando o `release` com ela (hoje usa a chave de debug). Guia de backup da keystore.
- **Publicação:** script `tool/release.sh` que confere que a versão do `pubspec.yaml` é nova, roda os testes, gera o APK `arm64-v8a` assinado e cria o release `vX.Y.Z` com o APK anexado. Passo a passo em `docs/08-distribuicao.md`.
- **Checagem de versão no app:** consulta o último release, compara com a versão instalada e informa se há versão mais nova. Roda ao abrir o app (no máximo uma vez por dia, em silêncio se falhar) e sob demanda em Ajustes.
- **Atualizar:** diálogo "Versão X.Y.Z disponível" com "Atualizar" e "Agora não"; baixa o APK com progresso e abre o instalador do Android. Permissão `REQUEST_INSTALL_PACKAGES` e orientação quando o Android pedir "Instalar apps desconhecidos".
- **Ajustes > Sobre:** mostra a versão instalada de verdade (hoje o wireframe diz 0.1.0) e a linha "Procurar atualização".
- **Dados preservados:** a instalação por cima mantém o banco; testes confirmam que a ordem de checagem (versão do app vs. versão do release) nunca oferece versão igual ou mais antiga.

## Fora de escopo

- Atualização silenciosa, sem toque do usuário (o Android não permite fora da Play Store).
- Canais de teste/beta, rollback e notas de versão elaboradas (o release leva só o número; o texto das notas pode aparecer no diálogo se vier de graça).
- iOS e Play Store.
- Backup automático antes de atualizar (o aviso de backup de Ajustes já existe, task 012).
- Publicar o código-fonte (o repositório já é público).

## Decisões do refinamento (todas resolvidas)

1. ~~Visibilidade do repositório~~ **Resolvida (2026-12-02):** `Lazaro-Barros/NormaTrack` é público, então o app baixa o APK dos releases do próprio repositório, sem login nem token.
2. **Formato da tag.** Decidido (2026-12-02): `vMAJOR.MINOR.PATCH`, igual ao `versionName` do `pubspec.yaml`; toda publicação sobe esse número (o `versionCode` sobe junto, exigência do Android).
3. **Pacote de instalação.** Decidido no spike (2026-12-02): `ota_update` 7.1.0. Baixa com progresso, confere SHA-256, cancela, instala pelo instalador do Android e já declara as permissões no manifest. Ver o journal.

## Critérios de aceite

- [ ] Existe keystore de release, fora do git, e o `flutter build apk --release` sai assinado com ela (`apksigner verify` confirma); sem `key.properties` o build de release falha com mensagem clara em vez de cair na chave de debug.
- [ ] `tool/release.sh` publica o release `vX.Y.Z` com o APK; recusa versão repetida ou menor que a do último release.
- [ ] Com um release mais novo publicado, o app avisa e atualiza; os dados (empresas, prazos, medições) continuam lá depois.
- [ ] Sem internet, em limite de API do GitHub ou com resposta inválida, a checagem automática não mostra erro; a manual em Ajustes mostra mensagem clara.
- [ ] Release com versão igual ou mais antiga que a instalada não oferece atualização (teste de domínio da comparação de versões).
- [ ] Ajustes > Sobre mostra a versão instalada e "Procurar atualização" mostra "Você está na versão mais recente" ou abre o diálogo.
- [ ] `docs/02` (RNF-07), `docs/05`, `docs/07`, `docs/08-distribuicao.md` (novo), `docs/decisoes.md` e o wireframe de Ajustes atualizados.
- [ ] `dart format .`, `flutter analyze` e `flutter test` sem erros; atualização de ponta a ponta conferida num aparelho ou emulador com duas versões reais.

## Links

- [Plano técnico](plan.md) · [Journal](journal.md) · [Protótipos](prototypes/)
