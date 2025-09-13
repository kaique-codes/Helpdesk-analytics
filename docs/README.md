
# Help Desk Intelligence – Análise Avançada de Chamados de TI

Projeto acadêmico-profissional para disciplina de Projeto de Software, com **3 camadas**:
- **Banco de Dados (SQL)** com modelo normalizado, histórico de interações e SLA por chamado.
- **Camada Analítica (Power BI)** com KPIs executivos e visões operacionais.
- **Entrega/Apresentação** com vídeo e repositório GitHub.

## 🎯 Objetivos
- Medir performance do suporte, SLA, gargalos e tendências.
- Mostrar domínio de **SQL + Power BI** e boas práticas de projeto.

## 🧱 Modelo de Dados (ERD)
```mermaid
erDiagram
    Usuarios ||--o{ Chamados : abre
    Tecnicos ||--o{ Chamados : atende
    Categorias ||--o{ Chamados : classifica
    Chamados ||--o{ Interacoes : possui

    Usuarios {{
        INT id_usuario PK
        VARCHAR nome
        VARCHAR departamento
        VARCHAR nivel_acesso
    }}
    Tecnicos {{
        INT id_tecnico PK
        VARCHAR nome
        VARCHAR especialidade
    }}
    Categorias {{
        INT id_categoria PK
        VARCHAR nome_categoria
        VARCHAR criticidade
    }}
    Chamados {{
        INT id_chamado PK
        INT id_usuario FK
        INT id_categoria FK
        INT id_tecnico FK
        DATETIME data_abertura
        DATETIME data_fechamento
        VARCHAR status
        VARCHAR prioridade
        INT sla_previsto
    }}
    Interacoes {{
        INT id_interacao PK
        INT id_chamado FK
        INT id_tecnico FK
        DATETIME data_interacao
        TEXT descricao
    }}
```
## 📂 Estrutura do repositório
```
helpdesk-analytics/
├── dataset/           # CSVs com ~350 chamados + dimensões
├── sql/
│   ├── 01_schema.sql  # DDL
│   ├── 02_load_data.sql
│   └── 03_queries.sql # consultas analíticas
├── powerbi/
│   └── measures_dax.txt
└── docs/
    └── README.md (este arquivo)
```

## 🚀 Como executar
1. **Crie o banco** e rode `sql/01_schema.sql`.
2. **Carregue os CSVs** da pasta `dataset/` (veja exemplos em `sql/02_load_data.sql` para MySQL/Postgres/SQL Server/SQLite).
3. (Opcional) **Execute consultas** de `sql/03_queries.sql` para validação.
4. **Power BI**:
   - Conecte nos CSVs (ou direto no banco).
   - Crie uma tabela de calendário (modelo em `powerbi/measures_dax.txt`).
   - Cole as **medidas DAX** do arquivo e monte os visuais sugeridos (abaixo).

## 📊 Visuais sugeridos (Power BI)
- **Visão Executiva**: % SLA Cumprido, Tempo Médio de Resolução, Total no mês, Linha do tempo Abertos x Fechados.
- **Operacional**: Barras de Chamados por Categoria/Criticidade; Heatmap por dia/horário; Ranking de Usuários e Técnicos.
- **Qualidade**: Pizza SLA Cumprido x Violado; Colunas de chamados críticos por departamento; Tabela detalhada com drilldown e histórico de interações.

## ✅ Critérios da disciplina cobertos
- 3 camadas (dados, análise e entrega).
- **Vídeo**: demonstrar queries + atualização do dashboard + insights.
- **GitHub**: código SQL, dataset, documentação e instruções completas.
- Linguagem de programação/escopo **livres**, conforme enunciado.

## 🧪 Validações rápidas
- `sql/03_queries.sql` traz: contagem por status, SLA, tempo médio por técnico, top usuários e heatmap de demanda.
- Dataset com distribuição realista de prazos e **violações de SLA**.

## 🗂️ Backlog/Sprints (modelo)
- **AC1**: modelagem, schema SQL, carga inicial, consulta básica.
- **AC2**: métricas de SLA, queries avançadas, início do dashboard.
- **AC3**: visões executiva/operacional, DAX e calendário.
- **Entrega final**: vídeo + README com prints e conclusões.

## 📌 Observações
- Todos os dados são **fictícios**.
- Ajuste funções de data/hora conforme seu SGBD (Postgres usa `DATE_PART/AGE`, SQL Server `DATEDIFF`, MySQL `TIMESTAMPDIFF`, SQLite `strftime`). 
- Você pode conectar o Power BI **direto ao banco** para refresh incremental.

---

Feito com ❤️ para demonstrar habilidades em SQL, modelagem de dados e Business Intelligence.
