# 🎴 SQL & Microsoft Copilot: Pokémon TCG Database

![Status](https://img.shields.io/badge/Status-Concluído-success?style=flat-square)
![License](https://img.shields.io/badge/Licença-MIT-blue?style=flat-square)
![Copilot](https://img.shields.io/badge/Microsoft_Copilot-0078D4?style=flat-square&logo=microsoft-copilot&logoColor=white)
![Inglês](https://img.shields.io/badge/Inglês_Técnico-41454A?style=flat-square)
![MySQL](https://img.shields.io/badge/MySQL-4479A1?style=flat-square&logo=mysql&logoColor=white)
![PowerShell](https://img.shields.io/badge/PowerShell-5391FE?style=flat-square&logo=powershell&logoColor=white)
![VSCode](https://img.shields.io/badge/VS_Code-007ACC?style=flat-square&logo=visual-studio-code&logoColor=white)

Este repositório é um projeto prático focado na convergência entre **IA Generativa** (*Microsoft Copilot*) e **Engenharia de Dados**, desenvolvido durante o Bootcamp [Bradesco GenAI & Dados](https://web.dio.me/track/bradesco-genai-dados) da [DIO](https://www.dio.me/).

## 🎯 Objetivo
O propósito deste módulo foi utilizar o **Microsoft Copilot** como um parceiro de *pair programming* para:

1. Modelar um banco de dados relacional para coleções de **Pokémon TCG**.

2. Escrever scripts ``SQL`` eficientes (**DDL** e **DML**).

3. Automatizar o processo de **Migration** utilizando scripts de shell (*PowerShell*), simulando um ambiente real de desenvolvimento de software.

## ⌨️ Cenário e o desafio técnico
O objetivo inicial era utilizar as capacidades de visão computacional da IA para:

1. Coletar imagens de cartas reais no site [Pokellector](https://pokellector.com).

2. Fornecer essas imagens ao **Copilot** para que ele identificasse os campos e gerasse o script ``SQL`` automaticamente.

### ❌ Problema
Durante a execução, houve uma limitação técnica: *a IA não suportou o tamanho dos arquivos de imagem e a complexidade do upload em massa.*

### ✅ Solução
Diante do obstáculo, a estratégia foi adaptada para Engenharia de Prompts Estruturados. Forneci as especificações técnicas das tabelas em formato de texto (inglês) para garantir a melhor interpretação da IA, resultando em um Schema robusto e normalizado.

## 🗂️ Estrutura do repositório
```
└── 📁 e-cards
    ├── 📁 assets                           # Identidade visual e exemplos de cards
    │   └── 🖼️ charizard_card.webp
    ├── 📁 db_scripts                       # Scripts SQL organizados por função
    │   ├── 📁 migration                    # Arquivos resultantes da migração
    │   │   └── 📄 001_migration_seeds.sql
    │   ├── 📁 seeds                        # Dados para população inicial e automação .ps1
    │   │   ├── 📄 001_initial_seeds.sql
    │   │   ├── 📄 002_bulk_cards_1.sql
    │   │   ├── 📄 003_bulk_cards_2.sql
    │   │   ├── 📄 004_bulk_cards_3.sql
    │   │   ├── 📄 migration.sql
    │   │   └── 📄 to_migration.ps1
    │   ├── 📁 tables                       # Definição das tabelas (Schema)
    │   │   └── 📄 001_create_tables.sql
    │   └── 📁 views                        # Definição das "tabelas virtuais" (Views)
    │       └── 📄 001_view_cards.sql
    ├── 📁 prompts                          # Registro dos prompts utilizados no Copilot
    │   └── 📄 tcs-cards.txt
    ├── 📄 LICENSE
    └── 📝 README.md
```

## 🛠️ Ferramentas Utilizadas

* **Microsoft Copilot**: Utilizado como parceiro de *Pair Programming* e modelagem.
* **Inglês Técnico**: Aplicado na elaboração de prompts estruturados para otimização de respostas da IA.
* **MySQL Workbench 8.0**: Design de Schema, gerenciamento de chaves estrangeiras e execução de scripts.
* **Windows PowerShell**: Automação de processos de infraestrutura (Scripting).
* **VS Code**: Editor de código principal para desenvolvimento SQL e PowerShell.

## 🔠 Seeds (População de Dados)
As **Seeds** (sementes) são scripts utilizados para inserir os dados iniciais em um banco de dados recém-criado. O objetivo é garantir que o sistema não comece vazio, fornecendo registros essenciais para testes ou para o funcionamento básico da aplicação.

No contexto deste projeto, as seeds foram organizadas em arquivos separados (como ``001_initial_seeds.sql``) para garantir que as tabelas de suporte, como **Types** e **Stages**, sejam preenchidas antes das cartas.

### Exemplo Prático (DML):
Para "semear" os dados, utilizamos o comando ``INSERT INTO``:

```SQL
-- Exemplo de Seed para a tabela de Tipos
INSERT INTO tbl_types (typeName) VALUES ('Fire'), ('Water'), ('Grass');

-- Exemplo de Seed para a tabela de Estágios
INSERT INTO tbl_stages (stageName) VALUES ('Basic'), ('Stage 1'), ('Stage 2');
```

> 💡 **Dica de Consulta**: Sempre execute as seeds das tabelas que possuem Chaves Primárias (``PRIMARY KEY``) antes das tabelas que dependem delas (``FOREIGN KEY``), para evitar erros de restrição de integridade.

## ⚙️ Criando Migrations automatizadas
Para facilitar o deploy do banco de dados, desenvolvi um script de automação no PowerShell [``to_migration.ps1``](./db_scripts/seeds/to_migration.ps1).

### O que é uma Migration?
As Migrations são os arquivos ``.sql`` que contêm as mudanças estruturais do banco (como ``001_create_tables.sql``).

Neste repositório, utilizei um script de automação em **PowerShell** (``.ps1``) para consolidar essas diversas migrações em um único arquivo de execução final, garantindo a ordem correta de montagem do banco de dados.

> ❓ `.ps1` é uma extensão, no **Windows** *especificamente*, para execução de códigos do PowerShell - equivalente a `.sh`, encontrada em ambiente **Linux**.

### O que o script faz?
Diferente de rodar arquivo por arquivo manualmente, este script:

1. **Mapeia o diretório**: Identifica onde os arquivos estão localizados *(o arquivo `.ps1` deve estar no mesmo nível de diretório que os scripts ``.sql``)*.

2. **Limpa o ambiente**: Remove versões antigas do arquivo de migração para evitar duplicidade.

3. **Concatena Inteligente**: Lê todos os arquivos ``.sql`` por ordem alfabética e os une em um único arquivo ``migration.sql``, adicionando o comando **GO** entre eles para garantir a execução correta no servidor.

### 1. Obter o diretório onde o script está
```Powershell
$scriptDirectory = Split-Path -Path $MyInvocation.MyCommand.Definition -Parent
```

* **$MyInvocation.MyCommand.Definition**: É uma variável automática do PowerShell que contém o caminho completo do script que está sendo executado.

* **Split-Path -Path ... -Parent**: Extrai apenas o diretório (a pasta), removendo o nome do arquivo.
    *Exemplo:* ``C:\Projetos\Scripts\merge.ps1`` → ``C:\Projetos\Scripts``

> 👉 *Resultado:* ``$scriptDirectory`` passa a ser a pasta onde o script está salvo.

### 2. Criar o caminho completo do arquivo final
```Powershell
$outputFile = Join-Path -Path $scriptDirectory -ChildPath "migration.sql"
```

* **Join-Path**: Junta partes de um caminho de forma segura, evitando erros com barras invertidas.

> 👉 *Resultado: cria algo como:* ``C:\Projetos\Scripts\migration.sql``

### 3. Verificar se o arquivo já existe e apagar
```Powershell
if (Test-Path $outputFile) {
    Remove-Item $outputFile
}
```

* **Test-Path**: Verifica se o arquivo existe.

**Remove-Item**: Apaga o arquivo.

> 👉 *Isso garante que o arquivo final comece vazio.*

### 4. Listar todos os arquivos .sql do diretório
```Powershell
$sqlFiles = Get-ChildItem -Path $scriptDirectory -Filter *.sql -File | Sort-Object Name
```

* **Get-ChildItem**: Lista arquivos e pastas. Aqui está filtrando apenas arquivos ``.sql``.

* **-File**: Garante que só arquivos (não pastas) sejam retornados.

* **Sort-Object Name**: Ordena alfabeticamente pelo nome do arquivo.

> 👉 *``$sqlFiles`` vira uma lista de arquivos .sql ordenados.*

### 5. Loop para concatenar os arquivos
```Powershell
foreach($file in $sqlFiles) {
    Get-Content $file.FullName | Out-File -Append -FilePath $outputFile
    "GO" | Out-File -Append -FilePath $outputFile
}
```

* **Get-Content $file.FullName**: Lê o conteúdo do arquivo SQL atual.

* **Out-File -Append -FilePath $outputFile**: Escreve no arquivo final, sem sobrescrever *(por isso o ``-Append``)*.

* **"GO" | Out-File -Append**: Adiciona a palavra **GO** após cada arquivo — *comum em scripts SQL para separar blocos*.

👉 **O arquivo final fica assim:**

```Código
-- conteúdo do arquivo 1
GO
-- conteúdo do arquivo 2
GO
...
```

### 6. Mensagem final
```Powershell
Write-Host "Todos arquivos foram combinados em $outputFile"
```

* **Write-Host**: Exibe texto no console.

### 📖 Como executar o script ``to_migration.ps1`` no PowerShell
Este guia explica como rodar o script de migração pelo terminal, incluindo diferentes formas de execução e possíveis problemas que podem ocorrer.

#### 1. Pré-requisitos
* Ter o **PowerShell** instalado *(já vem por padrão no Windows)*.
* O arquivo ``to_migration.ps1`` deve estar salvo no diretório correto.
* Pode ser necessário ajustar a política de execução de scripts:

```Powershell
Set-ExecutionPolicy -Scope CurrentUser RemoteSigned
```

Isso permite rodar scripts locais sem bloqueio.

#### 2. Formas de executar o script

**✔ Forma 1 — Estando na mesma pasta**

Se você já está dentro da pasta onde o script está salvo:

```Powershell
cd "C:\caminho\da\pasta\seeds"
.\to_migration.ps1
```

* O ``.\`` indica “executar este arquivo que está aqui”.

**✔ Forma 2 — Caminho completo sem espaços**

Se o caminho não tem espaços, pode rodar direto:

```Powershell
C:\www\databases\e-cards\db_scripts\seeds\to_migration.ps1
```

O **PowerShell** entende que é um arquivo executável.

**✔ Forma 3 — Caminho completo com espaços**

Se o caminho contém espaços, é obrigatório usar aspas e o operador de chamada ``&``:

```Powershell
& "C:\Users\geova\OneDrive\Documentos\Estudos\DIO - Bradesco GenAI e Dados\Do Excel ao SQL - Domine seus dados com inteligência\Utilizando Microsoft Copilot para escrever consultas SQL\e-cards\db_scripts\seeds\to_migration.ps1"
```

* As **aspas** agrupam o caminho inteiro.

* O ``&`` diz ao PowerShell que você quer ``executar`` o arquivo, não apenas imprimir o texto.

#### 3. Possíveis erros e soluções

**❌ “O termo não é reconhecido como cmdlet”**
* Ocorre quando há espaços no caminho e você não usou **aspas** ou ``&``.

* ✅ **Solução**: use & "caminho\com\espacos\arquivo.ps1".

**❌ “Execution of scripts is disabled”**
* O **PowerShell** pode bloquear scripts por padrão.

* ✅ **Solução**: habilite com:
```Powershell
Set-ExecutionPolicy -Scope CurrentUser RemoteSigned
```

**❌ Caminho incorreto**
* Se o arquivo não existe no caminho informado, o PowerShell retorna erro.

* ✅ **Solução**: confirme o caminho com ``Copy Path`` ou navegue até a pasta com ``cd``.

#### 3. Resumo das boas práticas
* Sempre use aspas se houver espaços no caminho.

* Use ``&`` para executar arquivos com caminho absoluto.

* Se estiver na pasta do script, prefira ``.\to_migration.ps1``.

* Ajuste a política de execução se necessário.

### Por que esse script é útil em migrations?
Em muitos projetos, cada alteração de banco é salva em um arquivo ``.sql`` separado.

Antes de enviar para produção, é comum juntar tudo em um único script. Esse script automatiza exatamente isso.

## 👁️ Views (Visualização de Dados Simplificada)
Uma View é uma *"tabela virtual"* baseada no resultado de uma consulta **SELECT**. Ela não armazena os dados fisicamente, mas funciona como um atalho para consultas complexas que envolvem múltiplos relacionamentos.

### Por que utilizar a ``vw_cards_with_fk_names``?
Como o banco de dados está normalizado, os nomes de **Types**, **Stages** e **Collections** estão em tabelas separadas. A **View** criada neste projeto automatiza os **LEFT JOINs** necessários, permitindo que qualquer usuário ou aplicação consulte os dados completos das cartas sem precisar escrever queries complexas repetidamente.

### Exemplo Prático de Consulta:
Em vez de realizar 3 ou 4 joins manualmente, basta consultar a View:

```SQL
-- Consultando a View para obter todos os dados detalhados
SELECT * FROM vw_cards_with_fk_names;

-- Exemplo: Filtrando cartas de uma coleção específica através da View
SELECT name, hp, attack FROM vw_cards_with_fk_names 
WHERE collectionSetName = 'Scarlet & Violet';
```

> 💡 **Dica de Consulta:** Use *Views* para proteger a lógica de negócio e simplificar o acesso aos dados para ferramentas de BI (como *Power BI* ou *Excel*), garantindo que nomes amigáveis sejam exibidos no lugar de chaves estrangeiras numéricas.

## 🏆 Autor
Desenvolvido por [**Geovanni Marques**](https://github.com/GeovanniMarques)
<br>
*Estudante de Análise e Desenvolvimento de Sistemas*

Sinta-se à vontade para contribuir, comentar ou sugerir melhorias!

## 📄 Licença
Este projeto está licenciado sob a [Licença MIT](https://opensource.org/license/MIT) - Veja mais detalhes no arquivo [LICENSE](./LICENSE).
<br>
Sinta-se à vontade para usar, modificar e distribuir este código, desde que os créditos sejam mantidos.