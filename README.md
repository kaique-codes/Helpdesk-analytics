# 📊 Helpdesk Analytics

Este projeto tem como objetivo analisar e visualizar dados de chamados de Helpdesk, utilizando **SQL** para modelagem do banco de dados, **Power BI** para construção de dashboards e **CSV** como fonte de dados.  
Ele pode ser usado como referência acadêmica e também como um case prático para portfólio em Business Intelligence.

---

## 🚀 Estrutura do Projeto

```
helpdesk-analytics/
│── dataset/           # Arquivos CSV de entrada
│── docs/              # Documentação adicional
│── powerbi/           # Arquivos e medidas DAX para Power BI
│── sql/               # Scripts SQL para criação e carga do banco
│── README.md          # Este arquivo
│── .gitignore         # Ignora arquivos desnecessários
│── LICENSE            # Licença do projeto
```

---

## 🗄️ Banco de Dados (SQL)

1. **01_schema.sql** → Criação do schema e tabelas.  
2. **02_load_data.sql** → Carga dos dados a partir dos arquivos CSV.  
3. **03_queries.sql** → Consultas SQL para análise dos chamados.  

### Requisitos
- **MySQL 8.0+** ou **PostgreSQL 14+**  
- Executar os scripts na ordem (`01 → 02 → 03`).  

---

## 📊 Dashboard (Power BI)

O dashboard foi construído no **Power BI Desktop** com as seguintes métricas:  
- Tempo médio de resolução por categoria.  
- Volume de chamados por técnico.  
- SLA de atendimento.  
- Evolução mensal de chamados.

Arquivo: `powerbi/measures_dax.txt` contém as medidas DAX utilizadas.

---

## 📂 Dataset

Os dados fictícios estão em `dataset/` e incluem:  
- **usuarios.csv** → informações dos usuários.  
- **tecnicos.csv** → técnicos de suporte.  
- **categorias.csv** → categorias de chamados.  
- **chamados.csv** → registros de chamados.  
- **interacoes.csv** → interações dos técnicos com os chamados.  

---

## 📄 Licença

Este projeto está licenciado sob a licença **MIT** – veja o arquivo [LICENSE](LICENSE) para mais detalhes.
