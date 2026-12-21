# Maintenance Inventory Dashboard

> **Portfolio case | Power BI | Internal maintenance parts inventory**
>
> A bilingual case describing a Power BI dashboard for maintenance inventory visibility. All example data in this case are **100% synthetic**.

## English

### Context

This case concerns an internal maintenance parts inventory dashboard built in Power BI. It addresses visibility across physical and accounting stock, open purchasing activity, and inventory coverage. No company, supplier, or system identity is disclosed.

### Problem

Inventory information was difficult to monitor and control across physical versus accounting stock, open purchase orders and requisitions, stockouts, obsolete or slow-moving items, and coverage. The case brings these views together with supplier and purchasing-process indicators.

### Solution

The dashboard is organized into **Analytical**, **Orders**, **Matrix**, and daily **Overview** pages. The described feature set includes supplier lead time and OTIF, search by order or supplier, and views of the ten longest and ten shortest lead times. It also includes coverage measures, a requisition approval SLA, daily movements, and a selectable process date.

Coverage is expressed against a target, such as two months. The example comparison uses previous-month consumption against stock plus open orders and requisitions. The target period and measure definitions should be configured to match the business rules used by an implementation.

### Data flow and architecture

The described flow starts with structured source files. Power Query/M applies file-structure validation and transforms the inputs for a dimensional model. DAX measures provide inventory coverage, lead-time and OTIF indicators, and requisition approval SLA calculations. The model feeds the report pages, with row-level security (RLS) roles by center and state.

The project format is PBIP. The stated technical work also includes model cleanup and performance improvement. This architecture describes the case at a functional level; source files and implementation artifacts are not included here.

```text
Source files (illustrative)
        ↓
Power Query/M — file-structure validation and transformation
        ↓
Dimensional model — cleaned model
        ↓
DAX measures — coverage, lead time / OTIF, requisition approval SLA
        ↓
Power BI pages — Analytical | Orders | Matrix | daily Overview
        ↓
RLS roles — center and state
```

### Technical decisions

- **Dimensional model:** organizes inventory and process information for analysis across the report pages.
- **Power Query/M validation:** checks input file structure before transforming data, helping surface format issues at ingestion.
- **DAX measures:** make coverage and SLA calculations explicit. Coverage compares previous-month consumption with stock plus open orders and requisitions against a configurable target, such as two months.
- **RLS by center and state:** separates report access according to the assigned role dimensions.
- **PBIP and model cleanup:** support a project-based Power BI workflow and a cleaner, performance-conscious model.

### Evidence and outcome

The portfolio deliverable is a described Power BI dashboard design and technical case covering its pages, measures, file-validation approach, and access-control model. No measured business impact or operational result is supplied.

**Measured impact:** [IMPACT TO FILL WITH VERIFIED EVIDENCE]

### Privacy, limitations, and reproducibility

All example data are **100% synthetic**. This case contains no real names, credentials, file paths, or system URLs. The package includes a static demo, a conceptual model diagram, DAX and Power Query examples, and a small synthetic CSV; none is a production PBIP project or original source data.

- [P1 interactive demo](https://viniciusfreitas0.github.io/#demo)
- [Model diagram](model/model.png) · [Mermaid source](model/model.mmd)
- [DAX measures](dax/measures.dax) · [Power Query validation](power-query/validate_inventory_files.m)
- [Synthetic inventory sample](samples/inventory_snapshot_synthetic.csv)

The case describes the stated feature set and technical approach. It does not claim that every feature is live, deployed, or validated in a production environment. The local demo and examples are illustrative; the original source data and production PBIP project are not included.

**Reproducibility outline:** use the included synthetic CSV to test the file-validation query; transform approved, anonymized inputs into a dimensional model; define and verify DAX measures against agreed business rules; configure and test RLS roles by center and state; then validate report pages, process-date selection, and model performance in Power BI. This remains an outline, not a claim that a production PBIP project is included.

## Português (Brasil)

### Contexto

Este case trata de um dashboard interno de estoque de peças de manutenção feito em Power BI. O foco é dar visibilidade ao estoque físico e contábil, às compras em aberto e à cobertura de estoque. Nenhuma empresa, identidade de fornecedor ou sistema é divulgada.

### Problema

Era difícil acompanhar e controlar o estoque físico em relação ao contábil, pedidos de compra e requisições em aberto, rupturas, itens obsoletos ou de baixo giro e cobertura. O case reúne essas visões com indicadores de fornecedores e do processo de compras.

### Solução

O dashboard é organizado nas páginas **Analytical**, **Orders**, **Matrix** e **Overview** diário. O conjunto de funcionalidades descrito inclui lead time e OTIF de fornecedores, busca por pedido ou fornecedor e visualizações dos dez maiores e dos dez menores lead times. Também inclui medidas de cobertura, SLA de aprovação de requisições, movimentações diárias e seleção da data de processo.

A cobertura é apresentada em relação a uma meta, como dois meses. O exemplo compara o consumo do mês anterior com o estoque somado aos pedidos e requisições em aberto. O período-alvo e as definições das medidas devem refletir as regras de negócio adotadas na implementação.

### Fluxo de dados e arquitetura

O fluxo descrito parte de arquivos estruturados. O Power Query/M valida a estrutura dos arquivos e transforma as entradas para um modelo dimensional. Medidas DAX fornecem cálculos de cobertura, indicadores de lead time e OTIF e SLA de aprovação de requisições. O modelo alimenta as páginas do relatório, com funções de segurança em nível de linha (RLS) por centro e estado.

O formato do projeto é PBIP. O trabalho técnico informado também inclui limpeza do modelo e melhoria de desempenho. Esta arquitetura descreve o case em nível funcional; os arquivos de origem e artefatos de implementação não estão incluídos aqui.

```text
Arquivos de origem (ilustrativos)
        ↓
Power Query/M — validação da estrutura e transformação
        ↓
Modelo dimensional — modelo tratado
        ↓
Medidas DAX — cobertura, lead time / OTIF, SLA de aprovação
        ↓
Páginas Power BI — Analytical | Orders | Matrix | Overview diário
        ↓
Funções RLS — centro e estado
```

### Decisões técnicas

- **Modelo dimensional:** organiza informações de estoque e processo para análise nas páginas do relatório.
- **Validação no Power Query/M:** verifica a estrutura dos arquivos antes da transformação e ajuda a identificar problemas de formato na entrada.
- **Medidas DAX:** tornam explícitos os cálculos de cobertura e SLA. A cobertura compara o consumo do mês anterior com o estoque mais pedidos e requisições em aberto em relação a uma meta configurável, como dois meses.
- **RLS por centro e estado:** separa o acesso ao relatório conforme as dimensões atribuídas à função.
- **PBIP e limpeza do modelo:** apoiam um fluxo de trabalho baseado em projeto Power BI e um modelo mais organizado, com atenção ao desempenho.

### Evidências e resultado

O entregável de portfólio é a descrição de um dashboard Power BI e de seu escopo técnico, incluindo páginas, medidas, abordagem de validação de arquivos e modelo de controle de acesso. Não foram fornecidos impactos de negócio medidos nem resultados operacionais.

**Impacto medido:** [IMPACTO A PREENCHER COM EVIDÊNCIAS VERIFICADAS]

### Privacidade, limitações e reprodutibilidade

Todos os dados de exemplo são **100% sintéticos**. Este case não contém nomes reais, credenciais, caminhos de arquivos ou URLs de sistemas. O pacote inclui demo estática, diagrama conceitual, exemplos DAX e Power Query e um pequeno CSV sintético; nada disso é um projeto PBIP de produção ou dado de origem original.

- [Demo interativa P1](https://viniciusfreitas0.github.io/#demo)
- [Diagrama do modelo](model/model.png) · [Fonte Mermaid](model/model.mmd)
- [Medidas DAX](dax/measures.dax) · [Validação Power Query](power-query/validate_inventory_files.m)
- [Amostra sintética de estoque](samples/inventory_snapshot_synthetic.csv)

O case descreve as funcionalidades e a abordagem técnica informadas. Não afirma que todas estejam ativas, implantadas ou validadas em produção. Os exemplos locais são ilustrativos; dados de origem e projeto PBIP de produção não estão incluídos.

**Roteiro de reprodutibilidade:** usar o CSV sintético incluído para testar a consulta de validação; transformar entradas aprovadas e anonimizadas em modelo dimensional; definir e verificar medidas DAX conforme regras acordadas; configurar e testar funções RLS por centro e estado; e validar páginas, data de processo e desempenho no Power BI. Continua sendo um roteiro, não uma afirmação de que existe projeto PBIP de produção.

---

**Portfolio / Portfólio:** [https://viniciusfreitas0.github.io/](https://viniciusfreitas0.github.io/) · **LinkedIn:** [https://www.linkedin.com/in/vinicius-de-freitas-ventura-4ba64320a/](https://www.linkedin.com/in/vinicius-de-freitas-ventura-4ba64320a/)
