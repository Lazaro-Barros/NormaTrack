# 07 — Design system e telas

**Versão 0.2** (2026-09-29, [task 004](../tasks/004-refinamento-visual/)): fundo tingido, cards sem borda, faixa de cabeçalho em petróleo, situação na cor forte do bloco de data e menos informação repetida. A v0.1 está no histórico do git.

Identidade visual mínima e inventário das telas principais. **Os valores deste documento prevalecem** sobre os wireframes se os dois divergirem.

| Onde | O quê |
|---|---|
| Este documento | Fonte da verdade: princípios, tokens, componentes, telas |
| [`lib/app/theme/`](../lib/app/theme/) | Implementação dos tokens em Flutter (`AppTheme.light`) |
| [`lib/app/widgets/`](../lib/app/widgets/) | Componentes compartilhados (ex.: `StatusChip`) |
| [`docs/design/wireframes/`](design/wireframes/) | Fonte dos wireframes, uma tela por arquivo `.dc.html` (HTML com estilos inline, legível como referência de layout e textos) |
| [Canvas no Claude](https://claude.ai/artifact/LGB1NY3JgjKgPWPLf7Sw7z) | Os mesmos wireframes renderizados e navegáveis (privado; compartilhar pelo menu Share) |

## Princípios

1. **Situação primeiro.** O usuário abre o app para saber o que vence. A situação e o prazo aparecem antes de qualquer outro dado.
2. **Uma informação, um lugar.** Cada dado aparece uma vez por item: nada de chip, cor e texto repetindo a mesma situação. Metadados secundários (CNPJ, módulo) ficam no detalhe, não nas listas.
3. **Cor com propósito.** Petróleo marca estrutura (faixa de cabeçalho, ações). Vermelho, âmbar e verde são só para situação.
4. **Nunca só a cor.** Toda situação tem texto ou ícone junto, para funcionar sob sol forte, para daltônicos e na impressão.
5. **Um padrão, vários módulos.** Prazo, lançamento e relatório têm a mesma aparência em Ambiental, Produtos Controlados e Qualidade.

## Tokens

Os nomes abaixo são os mesmos usados no código (`lib/app/theme/`). As telas não usam cor, tamanho nem raio soltos.

### Cores

| Token | Hex | Papel no Material 3 |
|---|---|---|
| `primary` | `#0E5A63` | `colorScheme.primary`; também `onSecondaryContainer` (texto do botão tonal) |
| `primaryStrong` | `#0A434A` | estado pressionado |
| `primarySoft` | `#DCEBEA` | `primaryContainer` e `secondaryContainer` (fundo do botão tonal) |
| `onPrimary` | `#FFFFFF` | `onPrimary` |
| `onBandMuted` | `#CFE5E3` | texto secundário na faixa de cabeçalho; nos widgets, `BandColors.of(context).muted` (fora do `ColorScheme`) |
| `ground` | `#E6EFEE` | `surface` (fundo das telas, petróleo bem claro) |
| `surface` | `#FFFFFF` | `surfaceContainerLowest` (cards, barras, sheets) |
| `surface2` | `#EDF2F1` | `surfaceContainerHigh` (trilho do segmentado) |
| `onBandSegment` | `#307179` | `BandColors.segment`: segmento não selecionado na faixa (branco a 14 % sobre o petróleo) |
| `divider` | `#E1E8E7` | `outlineVariant` (divisórias dentro de cards) |
| `borderStrong` | `#7F8B8A` | `outline` (borda de campos) |
| `ink` | `#1A1D1F` | `onSurface` |
| `ink2` | `#4A5055` | `onSurfaceVariant` |
| `ink3` | `#5E666B` | legendas e texto auxiliar |
| `placeholder` | `#6B7176` | placeholder de campos |

### Situação do prazo

A situação é derivada de `dueDate`, do maior lembrete e do estado do prazo (ver [domínio](03-dominio.md#regras-de-negócio-já-identificadas)). Cada uma tem um ícone fixo. A cor **forte** vai no bloco de data (com texto branco), no texto de situação e no ícone; a **suave** vai no fundo dos números do Painel, dos avisos e dos chips. Todos os pares têm contraste de pelo menos 4,5:1 (coberto por teste).

| Situação | Token | Forte | Suave | Ícone |
|---|---|---|---|---|
| Vencido | `statusOverdue` | `#A8261B` | `#FBE3E0` | x em círculo |
| A vencer | `statusDueSoon` | `#8A4B00` | `#FCEBD2` | relógio |
| Vigente | `statusOk` | `#1D6B45` | `#E2F1E8` | check em círculo |
| Renovado | `statusClosed` | `#4A5055` | `#E9ECEB` | setas de renovação |

Concluído e cancelado (task 006) também usam `statusClosed`, com ícones próprios (task 008): concluído `Icons.task_alt` (check em círculo cheio), cancelado `Icons.block` (círculo cortado). `StatusChip` aceita `icon` para isso.

Implementado como `ThemeExtension` em `StatusColors` (`StatusColors.of(context).resolve(StatusTone.overdue)`).

### Situação do registro em órgão

O domínio calcula `AuthorityRegistration.situationOn(hoje)` e a apresentação converte com `registrationDisplay` (`lib/features/companies/presentation/company_labels.dart`). É o mesmo no formulário e no detalhe da empresa, sempre com `StatusText` (texto colorido com ícone). O formulário **não** usa pílula, embora o wireframe `EmpresaForm` mostre uma.

| Caso | Rótulo | Tom |
|---|---|---|
| Sem registro | Não se aplica | nenhum (texto neutro, sem ícone) |
| Precisa obter | Precisa obter | `dueSoon` |
| Possui, validade vencida | Venceu `dd/MM/yyyy` | `overdue` |
| Possui, com validade | Até `dd/MM/yyyy` | `ok` |
| Possui, sem validade | Possui registro | `ok` |

### Faixa de cabeçalho

`BandColors` (`ThemeExtension`, `lib/app/theme/band_colors.dart`) tem `muted` = `onBandMuted`, para o subtítulo da faixa. A busca da faixa é um `SearchBar` estilizado por `searchBarTheme`: pílula branca sem borda nem sombra, altura 48.

### Tipografia

Títulos e números grandes em **Manrope** e o restante em **IBM Plex Sans**, embarcadas como asset (o app é offline). **Pendente:** os arquivos das fontes ainda não estão em `assets/fonts/`; até lá o Flutter usa a fonte padrão do sistema.

| Estilo (`TextTheme`) | Fonte | Peso | Tamanho/altura |
|---|---|---|---|
| `headlineMedium` | Manrope | 800 | 26/32 |
| `titleLarge` (título da faixa) | Manrope | 800 | 22/28 |
| `titleMedium` (título de seção) | Manrope | 700 | 16/22 |
| `bodyLarge` | IBM Plex Sans | 400 | 15/22 |
| `bodyMedium` | IBM Plex Sans | 400 | 13/18 |
| `labelLarge` | IBM Plex Sans | 600 | 15/20 |
| `labelMedium` (rótulo de campo) | IBM Plex Sans | 600 | 13/18 |
| `labelSmall` (chips, navegação) | IBM Plex Sans | 600 | 12/16 |
| `bodySmall` (ajuda, legenda) | IBM Plex Sans | 400 | 12/16 |
| `AppTypography.number` (destaque) | Manrope | 800 | 30/36, tabular |

Títulos de seção em frase normal, nunca em caixa alta (o sobretítulo da v0.1 saiu). Datas, quantidades e CNPJ usam algarismos tabulares (`FontFeature.tabularFigures()`). Datas sempre em `dd/MM/yyyy`.

**Fonte do sistema grande.** Componente de tamanho fixo não pode estourar quando o usuário aumenta a fonte no Android. Regra (task 009 no `StatTile`, task 011 no `DateBlock` e no `StatusBanner`): limitar a escala dentro do componente (`MediaQuery.textScalerOf(context).clamp(maxScaleFactor: 1.5)`) e calcular o tamanho linha a linha com `AppTypography.lineHeight(style, scaler)`, que escala o `fontSize` (no Android 14+ a escala não é linear) e arredonda para cima, como o `TextPainter`. Quem vai num `AppBar.bottom` expõe `heightOf(context)`. Componentes de altura só mínima (cards, linhas) não precisam disso.

### Espaço, raios e elevação

- **Espaçamento** (grade de 4): `xs 4`, `sm 8`, `md 12`, `lg 16`, `xl 24`, `2xl 32`, `3xl 48`. Margem lateral 16, entre cards 8, entre seções 16–18, dentro de card 16.
- **Raios:** `sm 8` (ícones pequenos), `md 12` (botões, campos, bloco de data), `lg 16` (cards, FAB), `xl 24` (faixa de cabeçalho, bottom sheets), `pill` (chips, segmentado, busca, navegação).
- **Superfícies:** cards brancos **sem borda e sem sombra** sobre o fundo tingido; itens de um mesmo grupo ficam num só card, separados por `divider`. A única sombra do app é a do FAB. Barra de navegação e barra de ações são brancas com cantos superiores arredondados.
- **Toque:** área mínima de 48 × 48.

### Ícones

Traço de 1,8 px com cantos arredondados, no tamanho 20 (16 em chips, 24 em destaque). Usar `Icons.*_outlined` ou `lucide_icons`. Cada módulo tem um ícone fixo: folha (Ambiental), escudo (Produtos Controlados) e frasco (Controle de Qualidade).

### Ícone do app

Escudo branco com a metade direita em verde-água (`#DCEBEA`) e check vazado, sobre petróleo (`#0E5A63`). Não usa outras cores nem texto (task 026). A referência em 1024 px e o gerador ficam em [`docs/design/icone/`](design/icone/). `python3 docs/design/icone/gerar.py` regenera os recursos Android: ícone adaptativo com fundo `@color/ic_launcher_background`, camada de frente e monocromático (ícone temático), mais o `ic_launcher.png` legado. Para mudar o desenho, altere o script e rode de novo. Não edite os PNGs à mão.

## Componentes

Cada componente vira um widget em `lib/app/widgets/` e é a única forma de desenhar aquele elemento.

Botões, campos, chips, segmentado, interruptores, navegação inferior, snackbar e diálogos já saem estilizados pelo `AppTheme`: use os widgets Material padrão (`FilledButton`, `OutlinedButton`, `TextField`, `NavigationBar`…) sem sobrescrever estilo.

| Widget | Uso |
|---|---|
| Faixa de cabeçalho | `AppBar` do tema (petróleo, cantos inferiores 24) com `BandTitle` ✅ no `title:` (título, `large` nas telas da barra inferior; subtítulo em `onBandMuted`, tabular), ações e no máximo **um** bloco extra abaixo: números, resumo em pílulas, abas (segmentado claro) ou busca. Se o bloco não couber no `AppBar`, criar `AppHeaderBand` em `lib/app/widgets/` |
| `StatusChip` ✅ | Situação com ícone e texto. Só onde não há bloco de data: histórico de ciclos, tabelas |
| `DeadlineCard` ✅ | Bloco de data preenchido com a cor forte da situação (dia com dois dígitos e mês; ano de dois dígitos ao lado do mês quando não é o ano corrente) + título + uma linha de contexto (categoria · órgão, ou a empresa) + texto relativo na cor da situação. Texto relativo: "Venceu / ontem", "Venceu / há n dias", "Vence / hoje", "Vence / amanhã", "Vence / em n dias"; vigente "Em n dias" até 365 e "Em n anos" acima. Sem chip. Altura mínima 68, sem altura fixa: com a fonte do sistema grande o card acompanha o `DateBlock` e os textos |
| `StatTile` ✅ | Número + rótulo na cor suave da situação, dentro da faixa do Painel: contagem em `AppTypography.number` e, abaixo, ícone do tom + rótulo no plural (`labelMedium`), ambos na cor forte. Tocar filtra a lista (também com contagem 0); o selecionado ganha anel de 2 na cor forte, sem mudar o tamanho. Altura 78 na escala 1 (`StatTile.height`), crescendo com a fonte do sistema até 1,5× (`StatTile.heightOf(context)` dá a altura para o `AppBar.bottom`; acima de 1,5× o rótulo encurta com reticências). Três lado a lado com `AppSpacing.sm` entre eles. Semântica: botão "n Rótulo", com estado selecionado |
| `PendingRow` ✅ | Lançamento periódico a fazer, num card próprio (não tocável): quadrado 40 na cor **suave** do tom com o ícone do contexto na cor forte, título (`titleSmall`, ex.: "Ruídos · Indústria Alfa"), período (`bodySmall` tabular, "Semana 46 · 09 a 15/11/2026"), situação em `StatusText` ("2 semanas atrasadas" vermelho, "A lançar" âmbar) e `FilledButton.tonal` "Lançar" à direita. Acima de 1,3× de fonte, o botão desce para baixo dos textos, alinhado à direita (task 015) |
| `PeriodNavigator` ✅ | Navegação entre períodos na faixa (`AppBar.bottom`), em pílula `BandColors.segment`: seta anterior, título (`titleMedium`) e subtítulo (`bodyMedium`, `BandColors.muted`) tabulares lidos juntos, seta próxima (`onNext == null` = desabilitada, ex.: período atual). Altura 56 na escala 1, cresce com a fonte até 1,5× (`PeriodNavigator.heightOf`) (task 014) |
| `MeasurementInputRow` ✅ | Linha de lançamento num card: número em círculo `primaryContainer`, nome (`labelLarge`) e "Anterior: 61,8" (`bodySmall`), campo decimal de 112 (`fieldWidth`; 152 nas estações, com `decimals: 2` e `maxIntegerDigits: 6`) com unidade em `suffixText` e menu ⋮ "Sem medição neste ponto". Aviso de limite com `StatusText` vermelho ("Acima do limite (70,0)") e erro com `FieldErrorText`, abaixo da linha. Sem medição: "Sem medição: motivo" abaixo do nome e só "Desfazer" à direita. Acima de 1,3× de fonte, o campo desce para baixo do nome (task 014) |
| `MeasurementPairInputRow` ✅ | Linha de lançamento com **dois** valores num card (ex.: resíduo gerado e armazenado): nome (`labelLarge`) e "Anterior: 120,0 · 80,0 kg" (`bodySmall`, tabular) com menu ⋮ "Sem medição neste tipo" à direita; abaixo, dois campos decimais lado a lado (`Expanded`), cada um com rótulo acima (`labelMedium`, ex.: "Gerada" e "Armazenada") e a unidade no sufixo; erro de cada campo com `FieldErrorText` abaixo dele. Sem número e sem aviso de limite. Sem medição: "Sem medição: motivo" abaixo do nome, sem campos, e "Desfazer" no lugar do ⋮. Acima de 1,3× de fonte, os campos ficam um embaixo do outro (task 016) |
| `DecimalInputFormatter` ✅ | Em `lib/app/formatters/`: dígitos e uma vírgula (ponto vira vírgula), casas e dígitos inteiros limitados; `parseDecimal` e `formatDecimal` ("64,0") para números pt-BR sem `intl` (task 014) |
| `NavRow` / `SwitchRow` ✅ | Linhas dentro de um card, separadas por `divider`. A navegável tem chevron; situação em texto colorido à direita. `NavRow(stackTrailing: true)`: acima de 1,3× de fonte a situação desce para baixo do título e do subtítulo (usado na seção Automonitoramento; task 020). O interruptor aplica na hora |
| `AppTextField` ✅ | Rótulo acima (obrigatório com `*`), nunca só placeholder. Ajuda opcional abaixo (`helperText`). Erro com ícone e texto. Formulários longos em seções, cada uma num card |
| `StatusBanner` ✅ | Situação em destaque no topo do detalhe do prazo, na cor suave: `DateBlock` + título (a situação em texto, na cor forte) + mensagem. Serve a todas as situações, não só vencido. Altura 76 na escala 1 (`StatusBanner.height`), crescendo com a fonte do sistema até 1,5× como o `DateBlock` (título e mensagem também limitados a 1,5×); `StatusBanner.heightOf(context)` dá a altura para o `AppBar.bottom` |
| `DateBlock` ✅ | Bloco de data na cor forte da situação (dia e mês; ano de 2 dígitos com `showYear`), sempre em uma linha cada. 48 × 52 na escala 1 (`DateBlock.width`, `DateBlock.height`); com a fonte do sistema grande cresce até 1,5× (`maxTextScale`): altura linha a linha e largura na proporção do mês (72 × 74 em 1,5×). `DateBlock.sizeOf(context)` dá o tamanho. Usado pelo `DeadlineCard` e pelo `StatusBanner` |
| `EmptyState` ✅ | Explica o próximo passo e oferece a ação (`FilledButton.tonal`, opcional), dentro de um card branco (onde o tonal tem contraste). `inline: true` devolve só o card, para ficar numa lista com outras seções (task 014) |
| `BandSegmentedButton` ✅ | Segmentado claro na faixa de cabeçalho (`AppBar.bottom`): segmentos em `onBandSegment` com texto branco, selecionado branco com texto petróleo. Ex.: categoria no formulário de prazo |
| `FieldErrorText` ✅ | Erro com ícone fora de um campo (ex.: abaixo da lista de lembretes) |
| `SectionCard` ✅ | Seção de tela: título em frase normal (e legenda à direita, descrição abaixo) sobre um card com os itens separados por divisória. Título longo quebra linha e, se não couber junto, a legenda desce para a linha de baixo (task 016) |
| `StatusText` ✅ | Situação em texto colorido com ícone, à direita de um `NavRow`. Sem tom: texto neutro, sem ícone. O texto quebra a linha quando não cabe (task 014) |
| `InfoRow` ✅ | Dado cadastral: rótulo à esquerda, uma ou mais linhas à direita (1ª em destaque), algarismos tabulares |
| `AppDropdownField` ✅ | Lista de opções com o layout do `AppTextField`; 1º item limpa o valor (`noneLabel`, padrão "Nenhuma"; "Nenhum" para órgão) |
| `AppSegmentedField` ✅ | Escolha única entre poucas opções num formulário ou sheet, com o layout do `AppTextField`: rótulo acima (`*` se obrigatório), `SegmentedButton` do tema na largura toda (sem ícone de selecionado; pode começar sem escolha), erro com ícone e ajuda abaixo; sem `onChanged` fica desabilitado, com o escolhido ainda marcado na cor suave (`primaryContainer`); quando um rótulo não cabe no segmento (fonte grande), as opções ficam uma embaixo da outra, com cantos `md`, em vez de quebrar a palavra (task 017). Ex.: classe e frequência do tipo de resíduo (task 016). Na faixa de cabeçalho, use o `BandSegmentedButton` |
| `AppMultiChoiceField` ✅ | Várias opções num formulário ou sheet, com o layout do `AppTextField`: rótulo acima (`*` se obrigatório), um `FilterChip` por opção quebrando linha (toque de 48), selecionado em petróleo com marca e texto brancos, erro com ícone e ajuda abaixo; rótulo abreviado pode ter o texto por extenso para o leitor de tela; sem `onChanged` fica desabilitado, com a escolha em cor suave. Ex.: dias de medição da ETA (task 017) |
| `AppActionBar` ✅ | Barra de ações no rodapé das telas internas (`Scaffold.bottomNavigationBar`), branca com cantos superiores 24 |
| `NoticeBanner` ✅ | Aviso dentro da tela, na cor **suave** de um `StatusTone`, com ícone e texto na cor forte; ênfase opcional em negrito (`labelMedium`) depois da mensagem. Sem altura fixa. Ex.: "Os dados ficam só neste aparelho. **Nenhum backup feito ainda.**" em Ajustes (task 012) |
| `showProgressDialog` ✅ | Diálogo bloqueante com indicador e rótulo ("Restaurando…") enquanto uma operação longa corre; voltar e tocar fora não fecham. Devolve o resultado ou propaga o erro (task 012) |
| `DestructiveButton` ✅ / `showConfirmDialog` ✅ | Ação destrutiva com contorno vermelho, sempre depois do diálogo de confirmação (`destructive: true` pinta o botão de confirmar de vermelho) |
| Botões | `FilledButton` primário: um por tela, no rodapé. `FilledButton.tonal`: ação secundária de destaque, com fundo `primarySoft` e texto `primary` (o `filledButtonTheme` não fixa cores: cada variante usa as do `ColorScheme`). `OutlinedButton`: secundária. Destrutivo: contorno vermelho + confirmação |

## Telas

A navegação inferior tem 3 destinos: **Painel**, **Empresas** e **Ajustes**. Nas telas internas ela dá lugar a uma barra de ações no rodapé.

| Tela | Requisitos | Conteúdo |
|---|---|---|
| Painel | RF-PRZ-05, RF-AMB-02 | Contagem por situação (`StatTile` que filtra a lista; conta só prazos) e próximos vencimentos de todas as empresas, com o nome da empresa no card (task 009). Acima dos vencimentos, "Lançamentos pendentes" com a contagem à direita do título e uma `PendingRow` por empresa, contexto e frequência (por estação na ETE e na ETA, com o nome dela no título; período mais antigo e "n semanas atrasadas"/"n meses atrasados" ou "A lançar"; resíduos com `Icons.recycling`); "Lançar" abre esse período. Com um tile selecionado a seção some; sem prazos, o vazio dos prazos fica `inline` abaixo dela (task 015) |
| Empresas | RF-EMP-01 | Busca na faixa, segmentado ativas/arquivadas; por empresa só nome, cidade/UF e pior situação |
| Empresa | RF-EMP-03/05 | Resumo de situação na faixa; seção "Prazos" no topo, fora dos módulos, com um `NavRow` ("n prazos em aberto" ou "Nenhum prazo em aberto" e, à direita, `StatusText` com "1 vencido · 1 a vencer" de largura limitada, que quebra linha) que abre "Prazos da empresa" (task 025); módulos habilitados; órgãos que se aplicam com situação do registro; dados cadastrais; gerar relatório e arquivar |
| Nova/editar empresa | RF-EMP-01/02/04/05 | Tela rolável em seções: Identificação · Endereço · Contato · Responsável legal · Módulos · Órgãos. Só a razão social é obrigatória |
| Registro em órgão | RF-EMP-05 | Bottom sheet aberto a partir de um órgão no formulário: situação (não se aplica / possui / precisa obter), nº, validade e observações |
| Prazos da empresa | RF-PRZ-01/02, RF-AMB-01/05/06, RF-PCT-01 | Todos os prazos da empresa, fora dos módulos (task 025): prazos em aberto em seções por categoria (Licenças, Laudos, Manutenções), com `DeadlineCard` e FAB "Novo prazo". Segmentado "Em aberto | Encerrados" na faixa (Encerrados: concluídos e cancelados, lista plana). Sem prazos, `EmptyState` |
| Módulo (ex.: Ambiental) | RF-AMB-02/03/04/07, RF-PCT-02/03 | Só os lançamentos, sem prazos (task 025). No Ambiental, a seção "Automonitoramento" com o `NavRow` "Ruídos" (pontos ativos no subtítulo, situação em `StatusText` à direita: "Em dia", "A lançar", "n semanas atrasadas" ou "Nenhum ponto cadastrado"); tocar abre a semana pendente mais antiga. Abaixo, "Resíduos" (`Icons.recycling`, "n tipos · semanal"; sem tipos, "Nenhum tipo cadastrado") ou, com tipos semanais e mensais, "Resíduos semanais" e "Resíduos mensais", cada uma com a sua situação ("n meses atrasados") e abrindo o período pendente mais antigo (task 016). Depois, uma linha por estação ativa (`Icons.water_drop_outlined`, nome, "ETE · quinzenal · 3 parâmetros" ou "ETA · seg, ter · 3 parâmetros", situação como nas demais; "Nenhum parâmetro" sem parâmetros ativos), que abre a estação no período pendente mais antigo, e por último "Estações e parâmetros" (`Icons.tune`, "n estações") para o cadastro. Sem estações ativas, só "ETE e ETA · Nenhuma estação cadastrada" (tasks 017 e 020). Em Produtos controlados, o card "Estoque". No Controle de qualidade, um `EmptyState` "Produtos e lotes em breve" até a Fase 4 (task 025) |
| Detalhe do prazo | RF-PRZ-01/04 | Faixa com título, nome da empresa (sem módulo, task 025), menu ⋮ e `StatusBanner`. Card de dados (categoria, órgão, um lembrete por linha) e seção "Histórico" com os ciclos (do mais novo ao mais antigo, `StatusChip` em cada). Barra: Editar + primário (Registrar renovação na licença; Concluir em laudo/manutenção; Reabrir em concluído/cancelado). Renovado é só leitura. **Sem "Nº do documento"** (C5/C13) |
| Novo prazo | RF-PRZ-01/02 | Categoria no segmentado da faixa; título, órgão, vencimento; lista de lembretes com a data de cada um e "Alertas a partir de …" (task 007) |
| Lembrete (sheet) | RF-PRZ-02 | Atalhos (sem os já escolhidos), dias antes do vencimento com a data do aviso, 0 = no dia |
| Lançamento periódico (ex.: Ruídos) | RF-AMB-02 | Faixa com `BandTitle` e ação "Pontos de medição" (`Icons.tune`), `PeriodNavigator` no `AppBar.bottom` (sem passar do período atual). `SectionCard` "Pontos de medição" com legenda "n de m" e um `MeasurementInputRow` por ponto; abaixo, `OutlinedButton` "Sem medição nesta semana" (motivo numa sheet, só nos pontos vazios). Rodapé com só "Salvar" (grava parcial); trocar de período ou sair com alterações pede "Descartar alterações?" (task 014) |
| Pontos de medição | RF-AMB-02 | Seções "Ativos" (legenda com a contagem) e "Desativados" com `NavRow` (subtítulo "Limite 70,0 dB(A)" ou "Sem limite"); FAB "Novo ponto". Sheet com Nome* e Limite máximo (unidade no campo); na edição, Desativar/Reativar e Excluir (confirmação) (task 014) |
| Lançamento de resíduos | RF-AMB-03/04 | Como o lançamento de ruídos, na frequência da rota (semanal ou mensal, "Mês anterior/Próximo mês"); ação "Tipos de resíduo". Um `SectionCard` por classe ("Classe I · perigosos", "Classe II-A · não perigosos, não inertes", "Classe II-B · não perigosos, inertes") com "n de m" e um `MeasurementPairInputRow` por tipo (Gerada e Armazenada em kg, anterior "120,0 · 80,0 kg"); só um dos dois preenchido dá "Informe a quantidade" no vazio. "Sem medição nesta semana/neste mês" nos tipos vazios (task 016) |
| Tipos de resíduo | RF-AMB-03/04 | Um `SectionCard` por classe com tipos ativos (legenda com a contagem, `NavRow` com a frequência) e "Desativados" ("Classe I · Semanal"); FAB "Novo tipo". Sheet com Nome*, Classe* (`AppSegmentedField` I / II-A / II-B com exemplos da classe abaixo) e Frequência (Semanal / Mensal, travada com lançamentos); na edição, Desativar/Reativar e Excluir (confirmação) (task 016) |
| Lançamento de estação (ETE e ETA) | RF-AMB-07 | Mesma estrutura do lançamento de ruídos (`SingleValueLaunch`), com o nome da estação na faixa, a empresa embaixo e a ação "Parâmetros da estação" (`Icons.tune`, abre a estação). `PeriodNavigator` na frequência da estação ("1ª quinzena de dezembro", "Quinzena anterior"; ETA: a data e o dia da semana, "Dia anterior"). `SectionCard` "Parâmetros" com "n de m" e um `MeasurementInputRow` por parâmetro (até duas casas, anterior "7,25", aviso "Acima do limite (8,5)"). Na ETA, em dia sem medição prevista, `NoticeBanner` neutro "Sem medição prevista neste dia. Lance só se o dia foi medido.". "Sem medição nesta quinzena/neste dia" nos parâmetros vazios. Estação desativada ou inexistente: `EmptyState` (task 020) |
| ETE e ETA (estações) | RF-AMB-07 | "ETE · efluentes" e "ETA · água" (legenda com a contagem, `NavRow` por estação: "Quinzenal · 3 parâmetros" ou "Segunda a sexta · 3 parâmetros") e "Desativadas" ("ETA · Todos os dias"); FAB "Nova estação". Sheet com Tipo* (`AppSegmentedField` ETE / ETA, fixo na edição), Nome*, Frequência (ETE: Semanal / Quinzenal / Mensal, travada com lançamentos) ou Dias de medição* (ETA: `AppMultiChoiceField`, "A mudança vale a partir de hoje."); na edição, Desativar/Reativar e Excluir (confirmação) (task 017) |
| Estação | RF-AMB-07 | Faixa com o nome da estação, a empresa e a ação "Editar estação". `SectionCard` "Parâmetros" (descrição "ETE · lançamento quinzenal" ou "ETA · lançamento diário, segunda a sexta"; `NavRow` com unidade e faixa, "Limite 6,0 a 8,0" ou "kg · sem limite") e "Desativados"; FAB "Novo parâmetro". Sheet com Nome*, Unidade, Limite mínimo e máximo; na edição, Desativar/Reativar e Excluir (confirmação). Até duas casas decimais (task 017) |
| Gerar relatório | RF-REL-01/03 | Botão tonal no detalhe da empresa quando Ambiental está habilitado. Faixa com a empresa, card “Período” com dois `NavRow` para datas e `AppMultiChoiceField` para Ruídos, Resíduos, ETE e ETA. Abre no mês atual com os quatro conteúdos selecionados. Rodapé “Gerar e compartilhar” abre a folha do Android com um `.xlsx` (task 018). |
| Ajustes | RF-PRZ-03, RNF-04, RNF-07 | `NoticeBanner` âmbar "Os dados ficam só neste aparelho. **Nenhum backup feito ainda.**" até o primeiro backup; seção Backup com `NavRow` "Fazer backup" (subtítulo vira "Último backup em DD/MM/AAAA") e "Restaurar backup" (seletor do Android, `showProgressDialog`, confirmação vermelha com o resumo e SnackBar com "Desfazer") (task 012). Seção Alertas: interruptor das notificações (`SwitchRow`) e, com a permissão negada, `NavRow` "Bloqueadas no Android" que abre as configurações (task 010). Seção Sobre: `NavRow` "NormaTrack" com a versão instalada e `NavRow` "Procurar atualização", que abre `showConfirmDialog` "Versão X.Y.Z disponível" (Agora não / Atualizar) e o diálogo de download com `LinearProgressIndicator` e Cancelar (task 022). "Antecedência padrão" do wireframe ainda não entrou |
| Produtos cadastrados | RF-PCT-02 | No módulo Produtos controlados, o card “Estoque” abre a lista com seções “Ativos” e “Desativados”, órgão e unidade em cada `NavRow` e ação “Novo produto” no rodapé. O formulário usa nome, unidade e escolha única de órgão, com confirmação ao desativar. |
| Estoque do produto | RF-PCT-03 | Detalhe com nome e órgão na faixa, ação “Editar produto” e competência mensal em `PeriodNavigator`. `SectionCard` e `InfoRow` apresentam estoque atual, resumo mensal e histórico. No mês corrente o resumo mostra “Saldo até hoje”. Em mês anterior mostra “Saldo final do mês”. “Dar entrada” e “Registrar consumo” no rodapé abrem o formulário de data e quantidade, com NF opcional na entrada. Produto desativado mantém o histórico disponível para consulta. |

Ainda não desenhada: lotes/estoque do Controle de Qualidade (Fase 4). A tela deve reutilizar o padrão de lançamento periódico.

## Suposições a validar

- Unidade dos ruídos em dB(A) — pergunta C6.
- ~~CNPJ opcional no cadastro de empresa — pergunta C5.~~ Confirmado em 2026-09-24: só a razão social é obrigatória (RF-EMP-04). O formulário ganha seções de endereço, contato, responsável legal e órgãos (task 003).
- Campo "Nº do documento" no prazo: fora do modelo e do detalhe (task 008); a cliente confirmou em 2026-12-03 que entra como opcional, junto com os anexos (RF-ANX-01, C36); ainda sem task.
