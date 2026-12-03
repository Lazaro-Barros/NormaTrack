# Journal — 026

Entradas em ordem cronológica, mais recentes no fim. Não apagar entradas antigas.

## 2026-12-03 — Task criada

**Feito**
- O usuário pediu um ícone para o app: flat, sem texto, fundo petróleo `#0E5A63`, símbolo branco com detalhe opcional em `#DCEBEA`, legível em 48 px. Pediu 4 variações, cada uma em 1024 px com fundo e só o símbolo em fundo transparente.
- Variações em [prototypes/](prototypes/), lado a lado em `prototypes/comparar.html` (também em 48/32 px com máscara): A · Escudo, B · Documento, C · Calendário, D · Ciclo.

**Decidido**
- O usuário escolheu a **A · Escudo**. Ela fica legível em 32 px e é a que mais diz "conformidade". B ficava carregada em tamanho pequeno; D era genérica demais.
- Sem `flutter_launcher_icons`: um script próprio gera os recursos e evita mais uma dependência de desenvolvimento.

## 2026-12-03 — Ícone aplicado

**Feito**
- `docs/design/icone/gerar.py` monta o SVG do escudo e o renderiza com o Chrome headless. Ele gera a referência de 1024 px (`normatrack-icone-{fundo,simbolo}`) e os PNGs das cinco densidades: `ic_launcher` legado de 48 dp, `ic_launcher_foreground` e `ic_launcher_monochrome` de 108 dp.
- `mipmap-anydpi-v26/ic_launcher.xml` (adaptativo com monocromático) e `values/ic_launcher_background.xml` (`#0E5A63`). O manifesto não mudou.
- Rodar o script duas vezes dá PNGs idênticos (md5 conferido).
- `flutter build apk --debug` OK. Instalado no emulador (Android 17): a tela "App info" mostra o escudo na máscara circular do sistema.
- Seção "Ícone do app" em `docs/07-design-system.md`.

**Decidido**
- PNG em vez de vector drawable, porque o `VectorDrawable` não tem máscara para o check vazado do monocromático (ver plan.md).
- Símbolo a 0,72 na camada adaptativa (~46 dp de 108), dentro do círculo seguro de 66 dp.

**Pendente / dúvidas**
- Não conferi o ícone temático (monocromático) ligado no launcher do emulador. Conferi só a renderização do PNG.
- O escudo também é o ícone do módulo Produtos Controlados (`docs/07-design-system.md`, "Ícones"). Os dois convivem sem conflito, mas fica anotado.
