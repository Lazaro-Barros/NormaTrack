# Plano técnico — 026

> **Plano autocontido.** Um agente sem o histórico da conversa deve conseguir implementar a task só com esta pasta, o `CLAUDE.md` e o código.

## Abordagem

Os recursos Android são gerados por um script Python que monta o SVG do símbolo e o renderiza em PNG com o Chrome headless. Os PNGs e o XML ficam versionados, então o build não depende do script.

## Contexto do repositório (em 2026-12-03)

- Flutter 3.47.9. `minSdk = flutter.minSdkVersion` (Android 7, API 24): o ícone legado ainda é usado por aparelhos antigos.
- `AndroidManifest.xml` usa `android:icon="@mipmap/ic_launcher"` e não tem `roundIcon`. Não precisa mudar.
- Hoje existem só os `mipmap-*/ic_launcher.png` padrão do Flutter. Não existe `mipmap-anydpi-v26`, nem `values/colors.xml`.
- A máquina não tem `rsvg-convert`, ImageMagick nem Pillow. O Chrome em `/Applications/Google Chrome.app` renderiza o SVG (`--headless=new --screenshot --default-background-color=00000000` preserva a transparência).

## Ordem de implementação

1. Rodar `python3 docs/design/icone/gerar.py`, criar `values/ic_launcher_background.xml` e `mipmap-anydpi-v26/ic_launcher.xml`, compilar e conferir no emulador. Commit `feat(app): ícone do NormaTrack [task 026]` direto na `main` e `git push origin main`.
2. Fechamento: critérios no README, journal, status `concluída` aqui e no índice `tasks/README.md`, nota de "Ícone do app" em `docs/07-design-system.md`. Pode ir no mesmo commit.

## Arquivos

| Arquivo | Conteúdo |
|---|---|
| `docs/design/icone/gerar.py` | Gera tudo; constantes de cor, geometria e escala no topo |
| `docs/design/icone/normatrack-icone-{fundo,simbolo}.{svg,png}` | Referência em 1024 px (fundo cheio, e símbolo sobre transparente) |
| `android/app/src/main/res/values/ic_launcher_background.xml` | `<color name="ic_launcher_background">#0E5A63</color>` |
| `android/app/src/main/res/mipmap-anydpi-v26/ic_launcher.xml` | `<adaptive-icon>` com `background` `@color/ic_launcher_background`, `foreground` `@mipmap/ic_launcher_foreground` e `monochrome` `@mipmap/ic_launcher_monochrome` |
| `mipmap-{mdpi,hdpi,xhdpi,xxhdpi,xxxhdpi}/ic_launcher.png` | Legado: 48/72/96/144/192 px |
| `mipmap-*/ic_launcher_foreground.png` | Camada de frente: 108/162/216/324/432 px, transparente |
| `mipmap-*/ic_launcher_monochrome.png` | Igual à frente, com o símbolo todo branco (o sistema usa só o alfa) |

## Regras de implementação

- Geometria do símbolo (tela de 1024): escudo `M512 214 L776 306 V500 C776 660 664 764 512 818 C360 764 248 660 248 500 V306 Z`, traço de 20 com junção arredondada; metade `x ≥ 512` em `#DCEBEA`; check `390,516 482,606 642,428`, traço 66, pontas arredondadas, **vazado** por máscara (transparente nas versões sem fundo).
- Camada adaptativa: símbolo escalado a 0,72 em torno do centro. Na tela de 108 dp ele fica com ~46 dp de altura, dentro do círculo seguro de 66 dp, e ocupa ~64% dos 72 dp visíveis.
- Legado: quadrado arredondado petróleo `x=y=40, 944×944, rx=208` na tela de 1024, símbolo sem escala.
- PNG em vez de vector drawable: o `VectorDrawable` não tem máscara, e o check vazado do monocromático precisaria do contorno do traço convertido em caminho. Alternativa descartada por esse custo.

## Testes

Não há código Dart. A verificação é visual e de build:

- `flutter build apk --debug` sem erro de recurso (`aapt`).
- Instalar no emulador e conferir o ícone no launcher (máscara circular) e, se o emulador tiver Android 13+, com o ícone temático ligado.
- `dart format .`, `flutter analyze` e `flutter test` continuam verdes.
