# HR Analytics — Turnover Prediction

> Projeto de análise de dados e Machine Learning voltado à identificação de padrões de turnover e previsão de desligamento de colaboradores.

---

## 📌 Resumo do Projeto

Este projeto tem como objetivo analisar dados de Recursos Humanos para compreender fatores associados ao turnover de colaboradores e desenvolver modelos preditivos capazes de apoiar a identificação de possíveis desligamentos. A solução combina análise exploratória, consultas SQL, tratamento de dados, engenharia de atributos e aplicação de algoritmos de Machine Learning.

A abordagem utiliza Python para análise e modelagem, SQL Server para armazenamento e consulta dos dados, Jupyter Notebook para desenvolvimento analítico e bibliotecas como Pandas, Seaborn, Matplotlib e Scikit-learn para tratamento, visualização e avaliação dos modelos.

```text
Base de Dados de RH → SQL Server → Análise Exploratória → Feature Engineering → Modelagem Preditiva → Avaliação dos Resultados
```

---

## 🎯 Objetivo

O objetivo principal do projeto é construir um fluxo analítico para investigar o turnover de colaboradores e avaliar modelos capazes de prever a variável `Attrition`.

O projeto busca responder questões como:

- Qual é a taxa geral de turnover da base analisada?
- Quais departamentos apresentam maior proporção de desligamentos?
- Qual a relação entre horas extras e turnover?
- Quais variáveis possuem maior influência na previsão de desligamento?
- Qual modelo apresenta melhor desempenho para detectar colaboradores com risco de saída?

A solução pode apoiar análises de People Analytics, auxiliando times de Recursos Humanos e gestão na identificação de padrões, priorização de ações preventivas e construção de indicadores para tomada de decisão.

---

## 🧠 Tecnologias Utilizadas

| Tecnologia | Utilização no Projeto |
|---|---|
| Python | Tratamento de dados, análise exploratória, modelagem e avaliação de modelos |
| Pandas | Leitura, manipulação e análise dos dados |
| NumPy | Suporte a operações numéricas |
| Matplotlib | Criação de gráficos e visualizações |
| Seaborn | Visualizações estatísticas e gráficos comparativos |
| Scikit-learn | Criação, treinamento e avaliação dos modelos de Machine Learning |
| SQL | Consultas analíticas e criação de KPIs sobre a tabela de funcionários |
| SQL Server LocalDB | Banco de dados utilizado para armazenar a tabela `employees` |
| SQLAlchemy | Criação da conexão entre Python e SQL Server |
| pyodbc | Driver de conexão com SQL Server |
| Jupyter Notebook | Desenvolvimento das análises, exploração dos dados e modelagem |
| Microsoft.Build.Sql | Projeto SQL localizado em `database/HR_Analytics` |

---

## 🗂️ Estrutura do Projeto

```text
02_hr_analytics_turnover_prediction/
│
├── data/
│   ├── processed/
│   └── raw/
│       └── WA_Fn-UseC_-HR-Employee-Attrition.csv
│
├── database/
│   ├── .vscode/
│   │   └── tasks.json
│   └── HR_Analytics/
│       └── HR_Analytics.sqlproj
│
├── notebooks/
│   ├── 01_data_exploration.ipynb
│   ├── 02_sql_to_python.ipynb
│   └── 03_feature_engineering.ipynb
│
├── outputs/
│   ├── charts/
│   │   ├── model_comparison_accuracy.png
│   │   ├── model_comparison_recall.png
│   │   └── random_forest_feature_importance.png
│   └── reports/
│
├── sql/
│   └── 01_basic_queries.sql
│
├── src/
│   ├── database_connection.py
│   └── load_to_sqlserver.py
│
└── requirements.txt
```

### Sugestão de organização futura

```text
02_hr_analytics_turnover_prediction/
│
├── data/
│   ├── raw/
│   └── processed/
│
├── notebooks/
│
├── src/
│   ├── data/
│   ├── features/
│   ├── models/
│   └── visualization/
│
├── sql/
├── outputs/
│   ├── charts/
│   └── reports/
│
├── README.md
├── requirements.txt
├── .gitignore
└── LICENSE
```

---

## ⚙️ Como Executar o Projeto

### 1. Clonar o repositório

```bash
git clone [link-do-repositorio]
cd 02_hr_analytics_turnover_prediction
```

### 2. Criar e ativar o ambiente virtual

```bash
python -m venv venv
```

No Windows:

```bash
venv\Scripts\activate
```

No Linux/Mac:

```bash
source venv/bin/activate
```

### 3. Instalar as dependências

```bash
pip install -r requirements.txt
```

### 4. Configurar o SQL Server LocalDB

O projeto utiliza SQL Server LocalDB com o banco de dados `HR_Analytics`.

A conexão está configurada no arquivo:

```text
src/database_connection.py
```

Configuração identificada:

```python
server = r"(localdb)\MSSQLLocalDB"
database = "HR_Analytics"
```

Antes de executar os notebooks que dependem do banco, certifique-se de que:

- O SQL Server LocalDB está instalado;
- O banco `HR_Analytics` foi criado;
- O driver `ODBC Driver 17 for SQL Server` está disponível no ambiente.

### 5. Carregar a base no SQL Server

Execute o script abaixo para carregar o arquivo CSV na tabela `employees`:

```bash
python src/load_to_sqlserver.py
```

Esse script lê a base localizada em:

```text
data/raw/WA_Fn-UseC_-HR-Employee-Attrition.csv
```

E cria/substitui a tabela:

```text
employees
```

### 6. Executar as análises

Abra o Jupyter Notebook:

```bash
jupyter notebook
```

Ordem sugerida de execução:

```text
notebooks/01_data_exploration.ipynb
notebooks/02_sql_to_python.ipynb
notebooks/03_feature_engineering.ipynb
```

---

## 📊 Funcionalidades ou Análises Realizadas

- Leitura e exploração inicial da base de dados de RH.
- Verificação de dimensões da base, colunas, tipos de dados e valores ausentes.
- Identificação de colunas numéricas e categóricas.
- Identificação de colunas constantes, como `EmployeeCount`, `Over18` e `StandardHours`.
- Carregamento da base CSV para SQL Server.
- Criação da tabela `employees` no banco `HR_Analytics`.
- Consultas SQL para geração de KPIs de turnover.
- Análise de turnover por departamento.
- Análise de turnover por horas extras.
- Análise de turnover por cargo.
- Cálculo de salário médio por departamento.
- Uso de CTE em SQL para análise departamental.
- Uso de Window Function para ranking salarial por departamento.
- Visualizações com Matplotlib e Seaborn.
- Tratamento de variáveis categóricas com `get_dummies`.
- Conversão da variável alvo `Attrition` para formato binário.
- Separação dos dados em treino e teste.
- Treinamento de modelos de classificação.
- Avaliação de modelos com acurácia, matriz de confusão, precision, recall e F1-score.
- Comparação entre Regressão Logística, Regressão Logística Balanceada, Random Forest e Random Forest ajustado.
- Exportação de gráficos para a pasta `outputs/charts`.

---

## 📈 Resultados e Insights

A base analisada possui 1.470 registros e 35 colunas. A variável alvo do projeto é `Attrition`, indicando se o colaborador saiu ou permaneceu na empresa.

Principais resultados identificados:

- A taxa geral de turnover da base é de aproximadamente **16,12%**.
- A base não apresentou valores ausentes nas colunas analisadas.
- Foram identificadas colunas constantes, como `EmployeeCount`, `Over18` e `StandardHours`, que foram removidas na etapa de modelagem.
- O departamento de `Sales` apresentou maior taxa de turnover entre os departamentos analisados.
- Colaboradores com `OverTime = Yes` apresentaram maior proporção de turnover em comparação aos colaboradores sem horas extras.
- A Regressão Logística Balanceada apresentou o melhor recall para a classe de turnover entre os modelos comparados.
- A Regressão Logística tradicional apresentou maior acurácia, mas menor capacidade de identificar corretamente os casos de desligamento.
- O modelo Random Forest ajustado foi utilizado para análise de importância das variáveis.

Comparação dos modelos identificada no notebook:

| Modelo | Accuracy | Recall Attrition | Precision Attrition | F1 Attrition |
|---|---:|---:|---:|---:|
| Logistic Regression | 0.8776 | 0.3617 | 0.7391 | 0.4857 |
| Balanced Logistic | 0.7415 | 0.6170 | 0.3333 | 0.4328 |
| Random Forest | 0.8435 | 0.0851 | 0.5714 | 0.1481 |
| Random Forest Improved | 0.8197 | 0.2766 | 0.4063 | 0.3291 |

O projeto mostra uma situação comum em problemas de classificação com dados desbalanceados: modelos com maior acurácia nem sempre são os melhores para identificar corretamente a classe minoritária. Nesse caso, o recall para `Attrition` é uma métrica importante, pois indica a capacidade do modelo de detectar colaboradores com risco de saída.

---

## 🖼️ Visualizações

O projeto possui gráficos exportados na pasta `outputs/charts`.

### Comparação de Recall dos Modelos

```markdown
![Comparação de Recall](./outputs/charts/model_comparison_recall.png)
```

![Comparação de Recall](./outputs/charts/model_comparison_recall.png)

### Comparação de Acurácia dos Modelos

```markdown
![Comparação de Acurácia](./outputs/charts/model_comparison_accuracy.png)
```

![Comparação de Acurácia](./outputs/charts/model_comparison_accuracy.png)

### Importância das Variáveis — Random Forest

```markdown
![Importância das Variáveis](./outputs/charts/random_forest_feature_importance.png)
```

![Importância das Variáveis](./outputs/charts/random_forest_feature_importance.png)

---

## 🚀 Aprendizados

- Estruturação de um projeto de dados para portfólio profissional.
- Leitura, exploração e preparação de dados de RH.
- Criação de indicadores de turnover com SQL.
- Integração entre Python e SQL Server utilizando SQLAlchemy e pyodbc.
- Utilização de notebooks para análise exploratória e modelagem.
- Tratamento de variáveis categóricas para Machine Learning.
- Construção e comparação de modelos de classificação.
- Interpretação de métricas como accuracy, precision, recall e F1-score.
- Análise de problemas com classes desbalanceadas.
- Exportação de gráficos para documentação e apresentação do projeto.
- Aplicação de conceitos de People Analytics em um contexto de negócio.

---

## 🔄 Próximos Passos

- Criar um arquivo `.gitignore` para evitar versionamento de arquivos temporários.
- Remover a pasta `__pycache__` do repositório.
- Adicionar um arquivo `LICENSE`.
- Criar scripts separados para treinamento e avaliação dos modelos.
- Salvar os resultados dos modelos em arquivos `.csv` ou `.json`.
- Adicionar relatórios consolidados na pasta `outputs/reports`.
- Criar uma versão do pipeline que execute diretamente a partir do CSV, sem depender obrigatoriamente do SQL Server.
- Melhorar o tratamento de dados e validação das variáveis.
- Testar novas técnicas para dados desbalanceados, como oversampling, undersampling ou SMOTE.
- Adicionar validação cruzada para avaliação mais robusta dos modelos.
- Criar um dashboard com os principais indicadores de turnover.
- Documentar a origem da base de dados, caso ela seja pública.
- Ajustar caminhos absolutos presentes em arquivos de configuração para caminhos relativos.

---

## 🤝 Contribuições

Contribuições são bem-vindas.

Para contribuir:

1. Faça um fork do projeto;

2. Crie uma branch para sua melhoria:

```bash
git checkout -b minha-melhoria
```

3. Faça o commit das alterações:

```bash
git commit -m "feat: melhoria no projeto"
```

4. Envie para o repositório:

```bash
git push origin minha-melhoria
```

5. Abra um Pull Request.

---

## 📄 Licença

Licença ainda não definida.

---

## 👤 Autor

**Kassem Mahmoud Hamdoun**  
Estudante de Engenharia de Controle e Automação | Dados, Analytics, Automação e Melhoria Contínua  

📧 Email: [kassem.m.hamdoun@gmail.com](mailto:kassem.m.hamdoun@gmail.com)  
🔗 LinkedIn: [linkedin.com/in/kassem-mahmoud](https://www.linkedin.com/in/kassem-mahmoud/)  
💻 GitHub: [github.com/kassemmoud](https://github.com/kassemmoud)