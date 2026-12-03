# 03 — Domínio

## Glossário

Nomes em código propostos em inglês — **a confirmar** (ver perguntas em aberto).

| Termo (cliente) | Significado | Nome em código |
|---|---|---|
| Empresa | Indústria atendida | `Company` |
| Módulo | Área regulatória habilitável por empresa | `ModuleType` |
| Licença | Autorização com validade emitida por órgão | `Deadline` (categoria `license`) |
| Prazo / vencimento | Qualquer data que exige ação e alerta | `Deadline` |
| Alerta | Aviso antes do vencimento | `Reminder` |
| Automonitoramento | Medições que a empresa é obrigada a fazer | — (agrupador) |
| Parâmetro | O que se mede periodicamente: ponto de ruído, pH, vazão, insumo… | `MeasurementParameter` |
| Medição / lançamento | Valor de um parâmetro num período, ou "sem medição" com justificativa | `Measurement` |
| Período | Dia, semana ISO, quinzena ou mês de um lançamento | `MeasurementPeriod` |
| Ponto de medição | Local fixo onde se mede ruído | `MeasurementParameter` (contexto `noise`) |
| R.S. — resíduos sólidos | Tipos de resíduo por classe (I, II-A, II-B), com quantidade gerada e armazenada por período | `MeasurementParameter` do contexto `waste` com `wasteClass` ([D016](decisoes.md#d016--resíduos-na-base-de-medições)) |
| R.P. — resíduos perigosos | São a Classe I dos resíduos sólidos (C7) | `WasteClass.classI` |
| ETE | Estação de Tratamento de Efluentes: trata o que sai da fábrica | `TreatmentStation` (contexto `effluent`) |
| ETA | Estação de Tratamento de Água: trata a água que entra | `TreatmentStation` (contexto `water`) |
| Dias de medição | Dias da semana em que uma ETA lança, com a data a partir da qual valem | `Weekdays` / `StationSchedule` |
| Produto químico | Insumo usado no tratamento, com a quantidade por período | `MeasurementParameter` de uma estação (um por produto) |
| Laudo | Análise técnica com data/resultado (não confundir com relatório exportado) | `Deadline` (datas) / `AnalysisResult` (valores) |
| Produto controlado | Produto químico fiscalizado por PF ou Exército | `ControlledProduct` |
| Órgão | Prefeitura, MAPA, ANVISA, SEMACE, IBAMA, Secretaria de Meio Ambiente, Conselho de Classe, PF, Exército (lista fixa) | `Authority` |
| Registro no órgão | Situação da empresa perante um órgão: possui registro ou precisa obter, com nº e validade | `AuthorityRegistration` |
| Responsável legal | Pessoa que responde legalmente pela empresa | `LegalRepresentative` |
| Razão social / nome fantasia | Nome jurídico / nome comercial | `legalName` / `tradeName` |
| Inscrição estadual | Registro na Sefaz estadual | `stateRegistration` |
| Nota fiscal | Documento fiscal da compra/uso | `invoiceNumber` |
| Lote | Unidade de produção rastreável | `Batch` |
| Matéria-prima | Insumo comprado para produção | `RawMaterialPurchase` |
| Relatório | Arquivo exportado (xlsx/docx) para o órgão | `ExportReport` |

## Decisão de modelagem

Os módulos têm campos diferentes e a cliente disse que "pode incluir mais coisas". Duas abordagens foram consideradas:

1. **Tabelas específicas** por tipo de registro — tipagem forte, relatórios simples, mas cada novo tipo exige migração.
2. **Registros genéricos configuráveis** (tipo de lançamento + campos dinâmicos) — flexível, mas complexo de validar e de exportar.

**Decisão: híbrido começando pelo simples** ([D015](decisoes.md#d015--medições-genéricas-por-período)). Entidades centrais tipadas (empresa, prazo, produto, lote). Para medições, uma estrutura semi-genérica de *parâmetro + valor* (`MeasurementParameter` / `Measurement`), que cobre ruído, ETE/ETA e laudos de análise sem uma tabela para cada caso. Reavaliar após a Fase 2.

## Modelo preliminar

Campos de controle omitidos no diagrama, mas presentes em todas as tabelas: `id` (UUID), `createdAt`, `updatedAt`, `deletedAt`.

```mermaid
erDiagram
    Company ||--o{ CompanyModule : habilita
    Company ||--o{ CompanyAuthority : registra
    Company ||--o{ Deadline : possui
    Deadline ||--o{ DeadlineReminder : lembra
    Deadline |o--o| Deadline : renova
    Company ||--o{ MeasurementParameter : define
    Company ||--o{ TreatmentStation : possui
    Company ||--o{ ControlledProduct : possui
    Company ||--o{ Product : fabrica

    MeasurementParameter ||--o{ Measurement : recebe
    TreatmentStation ||--o{ MeasurementParameter : agrupa
    TreatmentStation ||--o{ TreatmentStationSchedule : "opera nos dias"

    ControlledProduct ||--o{ ControlledProductMovement : movimenta

    Product ||--o{ RawMaterialPurchase : consome
    Product ||--o{ Batch : produz
    Batch ||--o{ BatchSale : vende
    Product ||--o{ MeasurementParameter : analisa

    Company {
        string legalName "obrigatorio"
        string tradeName
        string cnpj "14 digitos, unico"
        string stateRegistration
        string address "logradouro, numero, complemento, bairro, cidade, UF, CEP"
        string phone
        string email
        string legalRep "nome, CPF, telefone, e-mail"
        datetime archivedAt
    }
    CompanyAuthority {
        string authority "city_hall | agriculture_ministry | anvisa | semace | ibama | environment_secretariat | professional_council | federal_police | army"
        string status "registered | required"
        string registrationNumber
        date validUntil
        string notes
    }
    CompanyModule {
        string moduleType "environmental | controlled_products | quality"
        bool enabled
    }
    Deadline {
        string category "license | lab_report | maintenance"
        string authority "Authority (ver D007) | null"
        string title
        date dueDate
        string status "active | renewed | completed | cancelled"
        date completedOn "so com completed"
        string previousDeadlineId "ciclo anterior"
    }
    DeadlineReminder {
        int daysBefore "dias antes do vencimento"
    }
    MeasurementParameter {
        string context "noise | waste | effluent | water (tasks 013, 016)"
        string name "Portão principal, pH, Vazão..."
        string unit "dB(A), mg/L... opcional"
        string frequency "daily | weekly | biweekly | monthly"
        int position "ordem na lista"
        date startDate "a partir de quando cobra"
        real limitMin "opcional"
        real limitMax "opcional"
        datetime archivedAt
        string wasteClass "class_i | class_ii_a | class_ii_b, so em waste (task 016)"
        string stationId "so em effluent e water (task 017)"
    }
    Measurement {
        date periodStart "inicio do periodo"
        real value "null = sem medicao; em waste, a quantidade gerada"
        real stored "em waste, a quantidade armazenada (task 016)"
        string note "obrigatoria sem valor"
    }
    TreatmentStation {
        string context "effluent | water (task 017)"
        string name "ETE principal, SAAE..."
        string frequency "ETE weekly | biweekly | monthly; ETA daily"
        datetime archivedAt
    }
    TreatmentStationSchedule {
        date startDate "a partir de quando vale"
        int weekdays "mascara: bit 0 segunda ... bit 6 domingo"
    }
    ControlledProduct {
        string authority "federal_police | army"
        string name
        string unit
        datetime archivedAt
    }
    ControlledProductMovement {
        string type "inbound | consumption"
        date date
        int position "ordem dentro da data"
        int milliunits "quantidade em milésimos"
        string invoiceNumber "opcional em entradas"
    }
    Product {
        string name
    }
    RawMaterialPurchase {
        string month
        string material
        decimal quantity
        string unit
        string invoiceNumber
    }
    Batch {
        string code
        string month
        decimal quantityProduced
    }
    BatchSale {
        string month
        decimal quantity
    }
```

### Regras de negócio já identificadas

- **Estoque por lote** = `quantityProduced` − soma de `BatchSale.quantity`. É **calculado**, não digitado.
- **Consolidação anual** de um produto = soma dos lotes produzidos no ano, soma das vendas no ano e soma dos saldos em aberto.
- **Órgãos e módulos** são enums fixos no código, guardados por um código estável em texto ([D007](decisoes.md#d007--órgãos-e-módulos-como-enums-de-domínio)). Órgão sem registro na empresa = "não se aplica".
- **Registro vencido** (`validUntil` anterior a hoje) é derivado, não persistido.
- **Lembretes de prazo** ([D011](decisoes.md#d011--lembretes-de-prazo-em-tabela-filha)): cada prazo tem uma lista de dias antes do vencimento (`DeadlineReminder`), editável. O maior valor é a antecedência do alerta. Padrões: licença `150, 30, 10, 3, 0`; laudo e manutenção `30, 10, 3, 0` (C3).
- **Situação de um prazo** é derivada de `dueDate`, do maior lembrete e do estado, em relação à data atual. Em aberto: *vigente* → *a vencer* (do primeiro alerta até o dia do vencimento, inclusive) → *vencido* (a partir do dia seguinte). Fechado: *renovado*, *concluído* ou *cancelado*.
- **Renovar** cria um novo `Deadline` com a nova data, apontando para o anterior, e marca o anterior como `renewed`. A nova data é posterior à anterior (C20). Excluir o ciclo em aberto desfaz a renovação: o anterior volta a `active` (C20).
- **Concluir** vale para laudo e manutenção (RF-AMB-06): estado `completed` com `completedOn`. Concluído e cancelado podem ser reabertos.
- **Prazo da empresa** (D020): o prazo pertence à empresa, não a um módulo. É classificado pela categoria e pelo órgão (`authority`), e aparece mesmo sem nenhum módulo habilitado.
- **Próximos vencimentos** (RF-PRZ-05): prazos em aberto de empresas não arquivadas nem excluídas, sem depender de módulo habilitado (D020).
- **Medições** (task 013, [D015](decisoes.md#d015--medições-genéricas-por-período)): um parâmetro pertence a uma empresa e a um contexto (`noise`, `waste`, `effluent`, `water`), com frequência própria (nos de estação, a da estação). O período é identificado pela data de início: o próprio dia (diária), a segunda-feira da semana ISO (semanal), o dia 1 ou 16 (quinzenal, suposição C8) ou o dia 1 (mensal). Uma medição viva por parâmetro e período. Sem valor, a justificativa é obrigatória ("sem medição no período", C26). Período futuro não aceita lançamento; passado e atual podem ser lançados, editados ou apagados. Limites mínimo e máximo opcionais, estritos (igual ao limite está dentro). Mudar a frequência de um parâmetro com medições é recusado.
- **Pendências de lançamento** (C26) são **calculadas**: para cada empresa, contexto e frequência, do período de início do parâmetro até o período atual, um período é pendente se algum parâmetro não arquivado que já cobrava não tem medição (valor ou justificativa). O período atual é "A lançar"; os anteriores, "Atrasado". Parâmetro arquivado não cobra (nem o passado); empresa arquivada, excluída ou com o módulo desligado não aparece. Excluir a empresa exclui logicamente os parâmetros e as medições.
- **Resíduos** (task 016, [D016](decisoes.md#d016--resíduos-na-base-de-medições)): cada tipo de resíduo é um parâmetro do contexto `waste`, com classe obrigatória (Classe I = perigosos, II-A, II-B; C7), unidade kg, frequência semanal ou mensal e sem limites. O lançamento de um tipo num período tem a quantidade **gerada** (`value`) e a **armazenada** (`stored`), as duas obrigatórias juntas e não negativas (0 vale), ou "sem medição" com justificativa. As duas são só digitadas, sem cálculo entre elas; o campo “Armazenada” registra o total informado do que ficou no depósito mais o que entrou no período (C29). O relatório exporta esse valor por lançamento. O preenchimento dos registros antigos precisa ser confirmado antes de qualquer recálculo ou consolidação entre períodos. Nome do tipo único na empresa, mesmo em classes diferentes. Tipos semanais e mensais cobram em separado (uma linha por frequência no módulo e no Painel).
- **Estações de ETE e ETA** (task 017, [D017](decisoes.md#d017--estações-de-tratamento-e-dias-de-medição)): uma empresa pode ter várias (C8), cada uma com tipo (fixo), nome (único na empresa dentro do tipo) e frequência: ETE semanal, quinzenal ou mensal; ETA diária. A frequência vale para todos os parâmetros dela e trava depois do primeiro lançamento. A estação nasce com os parâmetros padrão (ETE: pH 6 a 8 e vazão em m³/dia; ETA: pH, cloro em mg/L e turbidez em uNT, C30), editáveis; cada produto químico é um parâmetro a mais. Nome de parâmetro único dentro da estação. Desativar a estação não mexe nos parâmetros; excluir leva dias, parâmetros e medições (excluir a empresa também).
- **Dias de medição da ETA** (task 017): ao menos um dia da semana; uma mudança vale a partir do dia em que é feita e o passado não muda. O dia só cobra lançamento se estava marcado na vigência daquela data (`TreatmentStation.chargesOn`).
- **Lançamento e pendências de ETE/ETA** (task 020, C31): uma pendência por **estação** (o grupo do Painel e do módulo é a estação). A ETE cobra todo período da frequência dela; a ETA cobra só os dias de medição **da vigência que valia naquele dia** (`TreatmentStation.chargesOn`), então mudar os dias não altera o passado. Estação desativada ou excluída não cobra (nem o passado); o atraso não tem limite de dias. A ETA lança dia a dia: no dia sem medição prevista a tela avisa e aceita lançamento opcional, que não cobra nem atrasa. Valor lançado não negativo, até seis dígitos inteiros e duas casas; fora da faixa só avisa.
- **Ainda não implementado:** notificações de medição (RF-AMB-08, task 021).
- **Produtos controlados** (tasks 023 e 024): cada produto da empresa pertence a um único órgão, Polícia Federal ou Exército (C32). O produto começa com saldo zero. Entradas aumentam o saldo e consumos diminuem o saldo disponível. O resumo mensal deriva das movimentações datadas. O saldo de abertura é o fechamento do mês anterior. O fechamento é a abertura mais as entradas e menos os consumos. O saldo é calculado e os consumos devem respeitar o estoque disponível (C10).
- **Diário de estoque** (task 024, C33/C34): registros com data civil local até hoje, em ordem de inclusão dentro de cada dia. Um lançamento retroativo deve preservar a cobertura de todos os consumos seguintes. Quantidades exatas com até três casas decimais, e NF opcional preservada como texto na entrada. Registros gravados ficam disponíveis para consulta após desativar o produto.
