# 026 — Ícone do app

| | |
|---|---|
| **Status** | concluída |
| **Fase** | — (identidade visual, fora do roadmap) |
| **Requisitos** | — (sem requisito específico; apoia RNF-07, distribuição do APK) |
| **Depende de** | — |
| **Wireframe** | — (protótipos em [prototypes/](prototypes/)) |

## Objetivo

Trocar o ícone padrão do Flutter pelo ícone do NormaTrack: escudo com check sobre fundo petróleo. Ele aparece no launcher, na lista de apps e no instalador do APK.

## Escopo

- Símbolo escolhido: **variação A · Escudo** (escudo branco com a metade direita em verde-água `#DCEBEA` e check vazado), sobre petróleo `#0E5A63`. As outras três variações ficam em `prototypes/` como descartadas.
- Ícone adaptativo (Android 8+): fundo em cor sólida e camada de frente em PNG por densidade.
- Ícone monocromático para o ícone temático do Android 13+.
- Ícone legado (`ic_launcher.png`, Android 7 e anteriores) em quadrado arredondado.
- Script `docs/design/icone/gerar.py`, que gera todos os PNGs a partir do desenho e deixa as versões de 1024 px em `docs/design/icone/`.

## Fora de escopo

- Splash (`launch_background.xml`): continua como está. No Android 12+ o sistema já mostra o ícone novo na abertura.
- Ícone para loja (Play Store): o app é distribuído por GitHub Releases (RNF-07).
- Pacote `flutter_launcher_icons`: não é usado. Os recursos são gerados pelo script e versionados.

## Critérios de aceite

- [x] `mipmap-anydpi-v26/ic_launcher.xml` declara fundo, frente e monocromático
- [x] PNGs de frente e monocromático em 108 dp nas cinco densidades (mdpi a xxxhdpi)
- [x] `ic_launcher.png` legado em 48 dp nas cinco densidades com o ícone novo
- [x] Cores restritas a `#0E5A63`, `#FFFFFF` e `#DCEBEA`
- [x] `python3 docs/design/icone/gerar.py` regenera os arquivos de forma idêntica
- [x] `flutter build apk --debug` compila e o ícone aparece no launcher do emulador
- [x] `dart format .`, `flutter analyze` e `flutter test` sem erros

## Links

- [Plano técnico](plan.md) · [Journal](journal.md) · [Protótipos](prototypes/)
