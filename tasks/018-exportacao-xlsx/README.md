# 018 — Exportação de medições em planilha

| | |
|---|---|
| Status | concluída |
| Fase | 2 — Automonitoramento ambiental |
| Requisitos | RF-REL-01, RF-REL-03 |
| Depende de | 014, 016 e 020 (concluídas) |
| Wireframe | [Gerar relatório](../../docs/design/wireframes/Relatorio.dc.html) |

## Objetivo

No detalhe da empresa, abrir “Gerar relatório”, escolher o intervalo e os conteúdos ambientais e gerar um arquivo Excel editável para compartilhar pela folha do Android.

## Escopo

Exportar os lançamentos salvos de Ruídos, Resíduos, ETE e ETA. O arquivo identifica a empresa e o filtro usado e apresenta uma aba por conteúdo escolhido. Word fica na task 019. A planilha usa a quantidade “Armazenada” informada em cada lançamento por tipo e período. A cliente definiu esse total como o que ficou no depósito mais o que entrou no período (C29).

## Critérios de aceite

- [x] O detalhe de uma empresa com Ambiental habilitado abre “Gerar relatório”.
- [x] A tela exige intervalo válido e pelo menos um conteúdo.
- [x] O arquivo inclui somente os lançamentos da empresa, dos conteúdos e do intervalo escolhidos e identifica o período completo de cada linha.
- [x] O histórico de itens arquivados é exportado. Registros excluídos ficam fora.
- [x] As medições são células numéricas. Zero é preservado e “Sem medição” mantém a justificativa em coluna de texto.
- [x] Resíduos mostram quantidades gerada e armazenada por tipo, classe e período, em kg. ETE e ETA identificam a estação e o parâmetro.
- [x] O Android oferece o arquivo `.xlsx` pela folha de compartilhamento. Um filtro sem lançamentos e uma falha de exportação têm mensagens distintas.
- [x] A planilha abre em um leitor independente e os comandos de verificação do projeto passam.

[Plano técnico](plan.md) · [Journal](journal.md)
