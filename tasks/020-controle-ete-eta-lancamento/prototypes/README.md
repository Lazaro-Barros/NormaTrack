# Protótipos — 020

Wireframes no formato de `docs/design/wireframes/` (390 × 844), com os estilos das telas de lançamento de ruídos (task 014) e de resíduos (016). Dados de exemplo: Indústria Alfa Ltda, hoje = quarta-feira 02/12/2026. `index.html` lista os cinco (o painel de pré-visualização do editor não carrega iframes: abra cada arquivo).

| Arquivo | Mostra |
|---|---|
| `ModuloAmbiental.dc.html` | "Automonitoramento": uma linha por estação ("ETE principal · A lançar", "SAAE de Jucas · 2 dias atrasados") e, no fim, "Estações e parâmetros" (cadastro da 017) |
| `Main.dc.html` | Painel com "ETE principal · Indústria Alfa" e "SAAE de Jucas · Indústria Alfa" entre as pendências; "Lançar" abre a estação no período |
| `LancamentoEte.dc.html` | ETE quinzenal: faixa com "1ª quinzena de dezembro", parâmetros (pH com aviso de faixa, Vazão com duas casas, Cal em kg), "Sem medição nesta quinzena"; ação da faixa abre os parâmetros da estação |
| `LancamentoEta.dc.html` | ETA diária num dia de medição: faixa com a data e o dia da semana |
| `LancamentoEtaDiaLivre.dc.html` | ETA num dia sem medição prevista (sábado): aviso neutro "Sem medição prevista neste dia", lançamento opcional, não cobra |

Provado/decidido: o lançamento de estação é a tela de ruídos com outro texto (faixa, `MeasurementInputRow`, "Salvar" no rodapé), o que sustenta o andaime compartilhado do [plano](../plan.md#generalização-da-tela-de-lançamento).
