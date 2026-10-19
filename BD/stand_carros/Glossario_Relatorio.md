# Glossário do Relatório — Stand de Carros

Explicação dos termos que aparecem no template do relatório, com exemplos aplicados ao nosso tema (stand de carros, Flask + SQL Server).

Os exemplos servem para perceber os conceitos. Os requisitos, atores e tabelas finais ainda estão por decidir em grupo.

---

## Índice

1. [Secção 2 — Requisitos](#1-secção-2--requisitos)
2. [Secção 2.2 — Casos de utilização (UML)](#2-secção-22--casos-de-utilização-uml)
3. [Secção 3.1 — Modelo de classes UML](#3-secção-31--modelo-de-classes-uml)
4. [Secção 3.2 — Esquema relacional](#4-secção-32--esquema-relacional)
5. [Secção 3.3 — Regras de negócio, asserções e gatilhos](#5-secção-33--regras-de-negócio-asserções-e-gatilhos)
6. [Secção 4 — Arquitetura e protótipo](#6-secção-4--arquitetura-e-protótipo)
7. [Outras partes do relatório](#7-outras-partes-do-relatório)
8. [Como tudo se liga](#8-como-tudo-se-liga)

---

## 1. Secção 2 — Requisitos

### Requisito
É uma coisa que o sistema **tem de cumprir**. Os requisitos dividem-se em dois tipos.

### Requisitos funcionais (RF)
Dizem **o que o sistema faz**: as funcionalidades e ações ao dispor do utilizador. Costumam escrever-se como *"O sistema deve permitir…"*.

| Código | Requisito                                                                     |
|--------|-------------------------------------------------------------------------------|
| RF01   | O sistema deve permitir consultar o catálogo de veículos disponíveis.         |
| RF02   | O sistema deve permitir filtrar veículos por marca, combustível, preço e ano. |
| RF03   | O sistema deve permitir ver o detalhe de um veículo.                          |
| RF04   | O cliente deve poder agendar um test drive.                                   |
| RF05   | O funcionário deve poder registar, editar e remover veículos.                 |
| RF06   | O funcionário deve poder gerir clientes.                                      |
| RF07   | O funcionário deve poder registar uma venda.                                  |
| RF08   | O funcionário deve poder confirmar ou cancelar test drives.                   |
| RF09   | O gestor deve poder consultar relatórios de vendas.                           |

### Requisitos não funcionais (RNF)
Dizem **como o sistema funciona** ou **que restrições tem**. São qualidades do sistema, não ações. As categorias habituais são desempenho, segurança, usabilidade, tecnologia, fiabilidade e manutenção.

| Código | Categoria   | Requisito                                                      |
|--------|-------------|----------------------------------------------------------------|
| RNF01  | Tecnologia  | A base de dados deve ser implementada em Microsoft SQL Server. |
| RNF02  | Tecnologia  | A aplicação deve ser desenvolvida em Python com Flask.         |
| RNF03  | Segurança   | A área de administração deve exigir autenticação.              |
| RNF04  | Usabilidade | A interface deve funcionar em computador e telemóvel.          |
| RNF05  | Desempenho  | A pesquisa no catálogo deve responder em menos de 2 segundos.  |
| RNF06  | Integridade | Um veículo não pode ser vendido mais do que uma vez.           |
| RNF07  | Usabilidade | A interface deve estar em português.                           |

> **Teste rápido:** se consegues imaginar um botão ou ecrã para aquilo, é **funcional**. Se é uma característica que se aplica ao sistema todo, é **não funcional**.

---

## 2. Secção 2.2 — Casos de utilização (UML)

### UML (Unified Modeling Language)
É uma linguagem **gráfica** normalizada para desenhar sistemas de software. Não é uma linguagem de programação, são diagramas com regras. No relatório usamos vários tipos: casos de utilização, pacotes, sequência, estados e classes.

Ferramentas possíveis: draw.io (diagrams.net), Visual Paradigm, StarUML, Lucidchart, PlantUML.

### Ator
É **quem (ou o quê) interage com o sistema** a partir de fora. Representa um **papel**, não uma pessoa concreta. A mesma pessoa pode ser dois atores diferentes. No diagrama desenha-se como um boneco.

| Ator                 | Descrição                                                           |
|----------------------|---------------------------------------------------------------------|
| Visitante            | Qualquer pessoa que abre o site; consulta o catálogo.               |
| Cliente              | Pessoa registada que agenda test drives e compra veículos.          |
| Funcionário          | Gere veículos, clientes, vendas e test drives.                      |
| Gestor/Administrador | Tudo o que o funcionário faz + relatórios e gestão de funcionários. |

Um ator também pode ser outro sistema, por exemplo um serviço de email que envia confirmações.

**Generalização entre atores:** quando um ator "herda" tudo o que outro faz. Por exemplo, o Gestor é um Funcionário com mais permissões. Desenha-se com uma seta de ponta triangular vazia.

### Caso de utilização (use case)
É **uma funcionalidade vista do lado do utilizador**, algo que um ator faz com o sistema e que lhe dá um resultado útil. Desenha-se como uma **elipse** com um verbo no infinitivo: *"Agendar test drive"*, *"Registar venda"*.

Na prática, cada **requisito funcional** dá origem a um ou mais casos de utilização.

### Diagrama de casos de utilização
Junta atores, casos de uso e as ligações entre eles, dentro de um retângulo que representa o **limite do sistema**.

```
          +------------------------ Stand de Carros ------------------------+
          |                                                                  |
Visitante ---- (Consultar catálogo)                                          |
          |          ^                                                       |
          |          : <<extend>>                                            |
          |    (Filtrar veículos)                                            |
          |                                                                  |
Cliente ----- (Agendar test drive) - - <<include>> - -> (Verificar disponib.)|
          |                                                                  |
Funcionário -- (Registar venda) - - - <<include>> - - -> (Selecionar cliente)|
          +------------------------------------------------------------------+
```

- **`<<include>>`**: o caso de uso **inclui sempre** o outro. Registar uma venda implica sempre selecionar um cliente.
- **`<<extend>>`**: o outro caso de uso **acontece opcionalmente** e acrescenta comportamento. Ao consultar o catálogo, *pode* filtrar-se.

### Diagrama de pacotes
Serve para **agrupar** casos de uso (ou classes) em módulos lógicos quando há muitos. Cada pacote é uma "pasta" desenhada como um retângulo com uma aba. Exemplo:

- Pacote **Catálogo**: consultar, filtrar, ver detalhe
- Pacote **Test Drives**: agendar, confirmar, cancelar
- Pacote **Vendas**: registar venda, anular venda
- Pacote **Administração**: gerir veículos, clientes, funcionários

Depois faz-se um diagrama de casos de utilização para cada pacote.

### Diagrama de sequência
Mostra **a ordem das mensagens** trocadas entre os participantes num cenário concreto, ao longo do tempo (de cima para baixo). Exemplo para "Agendar test drive":

```
Cliente        Interface (Flask)        Base de Dados
   |  escolhe data/hora  |                    |
   |-------------------->|  verifica slot     |
   |                     |------------------->|
   |                     |  slot livre        |
   |                     |<-------------------|
   |                     |  INSERT TestDrive  |
   |                     |------------------->|
   |  confirmação        |                    |
   |<--------------------|                    |
```

### Diagrama de estados
Mostra **os estados por que passa um objeto** e o que o faz mudar de estado. Exemplo para um test drive:

```
[início] --> Pendente --confirmar--> Confirmado --realizar--> Realizado --> [fim]
                |                        |
                +------cancelar----------+--> Cancelado --> [fim]
```

Outro exemplo possível: Veículo → Disponível → Reservado → Vendido.

### Especificação / detalhe de um caso de utilização
Para cada caso de uso importante, descreve-se o cenário em texto, normalmente numa tabela:

| Campo | Exemplo |
|---|---|
| Nome | Agendar test drive |
| Ator(es) | Cliente |
| Prioridade | Alta |
| Pré-condições | O veículo existe e está disponível. |
| Fluxo principal | 1. Cliente abre o detalhe do veículo. 2. Escolhe data e hora. 3. Sistema verifica disponibilidade. 4. Sistema regista o pedido com estado "Pendente". |
| Fluxos alternativos | 3a. Horário ocupado → sistema mostra erro e pede outra hora. |
| Pós-condições | Test drive registado como "Pendente". |

### Prioridade
Indica **a importância** de cada requisito ou caso de uso, para saber o que implementar primeiro. Pode ser Alta/Média/Baixa ou **MoSCoW**:
- **Must have**: obrigatório (ex.: registar venda)
- **Should have**: importante mas não crítico (ex.: filtros)
- **Could have**: desejável (ex.: relatórios com gráficos)
- **Won't have (this time)**: fica para trabalho futuro (ex.: pagamentos online)

---

## 3. Secção 3.1 — Modelo de classes UML

### Entidade do domínio
É uma "coisa" do mundo real que o sistema tem de guardar: **Veículo, Cliente, Venda, Test Drive, Funcionário, Marca**…

### Classe
É a representação de uma entidade no diagrama. Desenha-se como um retângulo com 3 partes: **nome**, **atributos** e (opcionalmente) **operações**.

```
+------------------+
|     Veiculo      |
+------------------+
| id: int          |
| marca: string    |
| modelo: string   |
| ano: int         |
| preco: decimal   |
| disponivel: bool |
+------------------+
```

### Atributo
É uma característica de uma classe: `marca`, `preco`, `nif`… Cada atributo tem um **tipo**.

### Associação
É uma **ligação** entre duas classes. Desenha-se como uma linha. Exemplo: Cliente —*compra*— Veículo.

### Multiplicidade (cardinalidade)
Indica **quantos objetos** de uma classe se ligam a um objeto da outra. Escreve-se em cada ponta da associação.

| Notação       | Significado    |
|---------------|----------------|
| `1`           | exatamente um  |
| `0..1`        | zero ou um     |
| `*` ou `0..*` | zero ou muitos |
| `1..*`        | um ou muitos   |

Exemplo: `Cliente 1 ——— 0..* Venda`. Um cliente pode ter 0 ou várias vendas, e cada venda pertence a exatamente 1 cliente.

Tipos de relação que daí resultam:
- **1:1**: um veículo tem no máximo uma venda.
- **1:N**: um cliente tem várias vendas.
- **N:M**: vários clientes fazem test drive a vários veículos. Na base de dados passa a ser uma tabela intermédia.

### Papel (role)
É o **nome da função** que uma classe desempenha numa associação, escrito junto à ponta da linha. Exemplo: na associação entre Funcionário e Venda, o funcionário tem o papel de `vendedor`. Numa auto-associação de Funcionário, um tem o papel de `supervisor` e o outro de `subordinado`.

### Restrição (constraint)
É uma **regra** sobre os atributos ou associações, escrita entre chavetas no diagrama. Exemplos: `{preco >= 0}`, `{nif único}`, `{ano entre 1950 e ano atual}`.

### Outros conceitos que podem aparecer
- **Classe de associação**: uma associação que tem atributos próprios. Exemplo: TestDrive, entre Cliente e Veículo, com `data_hora` e `estado`.
- **Generalização / herança**: uma classe "é um tipo de" outra. Exemplo: `Carro` e `Mota` são tipos de `Veiculo`. Desenha-se com uma seta de triângulo vazio.
- **Agregação / composição**: relação "todo–parte" (losango vazio/cheio). É pouco comum neste tipo de projeto.

> **Diferença para o esquema relacional:** o diagrama de classes é **conceptual** e não fala em chaves estrangeiras nem em tabelas. O esquema relacional (3.2) é a **tradução** disso para tabelas.

---

## 4. Secção 3.2 — Esquema relacional

### Modelo relacional / relação
No modelo relacional, uma **relação** é uma **tabela**. Cada linha é um registo (tuplo) e cada coluna é um atributo.

### Esquema de relação
É a **descrição** de uma tabela: nome, atributos e chaves. Escreve-se normalmente assim, com a chave primária sublinhada e as estrangeiras em itálico ou com `FK`:

```
Veiculos(id, marca, modelo, ano, preco, quilometragem, combustivel, disponivel)
Clientes(id, nome, email, telefone, nif)
Vendas(id, cliente_id → Clientes, veiculo_id → Veiculos, data_venda, preco_final)
```

### Domínio
É o **conjunto de valores permitidos** para um atributo: o tipo mais as restrições. Exemplos:
- `ano`: SMALLINT entre 1950 e 2100
- `combustivel`: um de {Gasolina, Gasóleo, Híbrido, Elétrico, GPL}
- `nif`: CHAR(9), só dígitos

### Chave primária (PK — Primary Key)
É o atributo (ou conjunto de atributos) que **identifica cada linha de forma única**. Não pode repetir-se nem ser nulo. Exemplo: `Veiculos.id`.

### Chave estrangeira (FK — Foreign Key)
É o atributo que **aponta para a chave primária de outra tabela** e cria a ligação entre tabelas. Exemplo: `Vendas.cliente_id` referencia `Clientes.id`. A base de dados impede que exista uma venda de um cliente que não existe.

Opções úteis na FK:
- `ON DELETE CASCADE`: se apagar o cliente, apaga também as linhas que dependem dele.
- `ON DELETE NO ACTION` (por omissão): impede apagar o cliente se tiver vendas.

### Regras de integridade
São restrições que a **própria base de dados** garante, independentemente da aplicação:

| Restrição     | O que faz                               | Exemplo                                                    |
|---------------|-----------------------------------------|------------------------------------------------------------|
| `NOT NULL`    | O campo é obrigatório.                  | `nome NOT NULL`                                            |
| `UNIQUE`      | O valor não se pode repetir.            | `nif UNIQUE`, `email UNIQUE`                               |
| `DEFAULT`     | Valor usado se não for indicado nenhum. | `disponivel DEFAULT 1`, `data_venda DEFAULT SYSDATETIME()` |
| `CHECK`       | Condição que tem de ser verdadeira.     | `CHECK (preco >= 0)`                                       |
| `PRIMARY KEY` | Identificador único e não nulo.         | `id`                                                       |
| `FOREIGN KEY` | Integridade referencial entre tabelas.  | `cliente_id → Clientes(id)`                                |

### Normalização (conceito relacionado)
Pode não vir no template, mas o professor costuma perguntar. É o processo de organizar as tabelas para **evitar repetição de dados** e anomalias. Por exemplo, em vez de escrever "BMW" em cada veículo, pode haver uma tabela `Marcas`. As formas normais habituais são 1FN, 2FN e 3FN.

---

## 5. Secção 3.3 — Regras de negócio, asserções e gatilhos

### Regra de negócio
É uma **regra do funcionamento real do stand** que o sistema tem de respeitar. Algumas garantem-se com CHECK/UNIQUE. As mais complexas precisam de asserções ou gatilhos. Exemplos:
- Um veículo vendido deixa de estar disponível.
- Não se pode vender um veículo que já não esteja disponível.
- Um veículo não pode ter dois test drives à mesma hora.
- Não se pode agendar test drive para uma data no passado.
- O preço final de venda não pode ser inferior a X% do preço de tabela.

### Asserção (assertion)
Em SQL normalizado, `CREATE ASSERTION` define uma condição que **tem de ser sempre verdadeira na base de dados inteira**, podendo envolver várias tabelas.

> ⚠️ **O SQL Server não suporta `CREATE ASSERTION`** (e o Oracle também não). As alternativas habituais são:
> - um `CHECK` que chama uma **função** (`CREATE FUNCTION`), para regras que consultam outras tabelas;
> - um **gatilho** (trigger) que valida e faz `ROLLBACK` se a regra for violada.
>
> No relatório pode escrever-se a asserção "teórica" e depois mostrar como foi implementada no SQL Server.

Exemplo teórico:
```sql
CREATE ASSERTION VeiculoVendidoIndisponivel CHECK (
    NOT EXISTS (SELECT * FROM Vendas v JOIN Veiculos c ON c.id = v.veiculo_id
                WHERE c.disponivel = 1)
);
```

### Gatilho (trigger)
É código SQL que **corre automaticamente** quando acontece um evento numa tabela (`INSERT`, `UPDATE`, `DELETE`). Serve para **validar** regras ou **atualizar** dados automaticamente.

No SQL Server existem:
- `AFTER` (ou `FOR`): corre depois da operação e pode fazer `ROLLBACK`.
- `INSTEAD OF`: corre **em vez** da operação.
- As tabelas virtuais **`inserted`** e **`deleted`** contêm as linhas novas e antigas.

Exemplo — ao registar uma venda, o veículo fica indisponível:
```sql
CREATE TRIGGER trg_Vendas_MarcarVendido
ON dbo.Vendas
AFTER INSERT
AS
BEGIN
    UPDATE v
    SET v.disponivel = 0
    FROM dbo.Veiculos v
    JOIN inserted i ON i.veiculo_id = v.id;
END;
```

Exemplo — impedir test drives no passado:
```sql
CREATE TRIGGER trg_TestDrives_NaoPassado
ON dbo.TestDrives
AFTER INSERT
AS
BEGIN
    IF EXISTS (SELECT 1 FROM inserted WHERE data_hora < SYSDATETIME())
    BEGIN
        RAISERROR (N'Não é possível agendar test drives no passado.', 16, 1);
        ROLLBACK TRANSACTION;
    END
END;
```

### Outros objetos que podem ser úteis
- **Stored procedure** (`CREATE PROCEDURE`): um bloco de SQL guardado na base de dados e chamado pela aplicação. Exemplo: `sp_RegistarVenda`.
- **View** (`CREATE VIEW`): uma "tabela virtual" feita a partir de uma consulta. Exemplo: `vw_VeiculosDisponiveis`.
- **Transação**: um conjunto de operações que ou são **todas** feitas ou **nenhuma** (`BEGIN TRAN` / `COMMIT` / `ROLLBACK`).

---

## 6. Secção 4 — Arquitetura e protótipo

### Arquitetura
É a **organização geral** do sistema: que camadas existem e como comunicam. No nosso caso:

```
Browser (HTML/CSS)  <-->  Flask (Python, app.py)  <-->  SQL Server (pyodbc)
   apresentação             lógica de negócio              dados
```

Isto é uma **arquitetura em 3 camadas** (cliente–servidor).

### Protótipo
É a **versão funcional** (mesmo que simplificada) da aplicação que demonstra o sistema, ou seja, o site em Flask.

### Módulo
É uma **parte da aplicação** com um conjunto de funcionalidades relacionadas. Normalmente coincide com os pacotes da secção 2.2: Catálogo, Test Drives, Vendas, Administração.

### Diagrama de Interação e Lógica de Negócio
Mostra **como o utilizador navega** entre páginas e o que acontece em cada passo, incluindo que dados são lidos ou gravados. Pode ser um fluxograma, um diagrama de sequência ou um mapa de navegação:

```
Página inicial --clicar veículo--> Detalhe --submeter formulário--> Test drive registado
      |                                                                    |
      +-- filtros (GET /?marca=...) --> SELECT com WHERE                   +-- INSERT TestDrives
```

### Formulários
São os **ecrãs onde o utilizador introduz dados**: agendar test drive, registar veículo, registar venda… No relatório mostram-se capturas de ecrã com a explicação dos campos.

### Relatórios (reports)
São os **ecrãs ou listagens que apresentam informação agregada** da base de dados. Exemplos: total de vendas por mês, veículos mais procurados para test drive, faturação por marca.

### Ligações
São os **links/navegação** entre ecrãs, ou seja, de que página se vai para qual.

### Dados de entrada e saída
- **Entrada**: o que o utilizador fornece (campos do formulário, filtros).
- **Saída**: o que o sistema devolve (listagem, mensagem de confirmação, relatório).

### Privilégios de acesso
Indicam **quem pode aceder a quê**. Ligam-se aos atores:

| Módulo             | Visitante | Cliente | Funcionário | Gestor |
|--------------------|:---------:|:-------:|:-----------:|:------:|
| Catálogo           |     ✔    |    ✔   |      ✔     |   ✔   |
| Agendar test drive |           |    ✔   |      ✔     |   ✔   |
| Registar venda     |           |         |      ✔     |   ✔   |
| Relatórios         |           |         |             |   ✔   |

Isto pode ser feito na aplicação (login) e/ou na base de dados (utilizadores e `GRANT`/`REVOKE` no SQL Server).

### Interrogações à base de dados (secção 4.2)
"Interrogação" é o termo em português para **query** (consulta). Nesta secção põe-se o **SQL que a aplicação usa**: os `SELECT`, `INSERT`, `UPDATE` e `DELETE` de cada funcionalidade, sobretudo os mais interessantes (com `JOIN`, `GROUP BY`, subconsultas…). Exemplo:

```sql
-- Faturação por marca no ano corrente
SELECT v.marca, COUNT(*) AS num_vendas, SUM(vd.preco_final) AS total
FROM dbo.Vendas vd
JOIN dbo.Veiculos v ON v.id = vd.veiculo_id
WHERE YEAR(vd.data_venda) = YEAR(GETDATE())
GROUP BY v.marca
ORDER BY total DESC;
```

**Lógica de negócio:** é a parte do sistema que aplica as regras do stand, por exemplo "ao vender, marcar como indisponível". Pode estar no Python (Flask) ou na base de dados (triggers, procedures). O relatório deve deixar claro onde fica cada regra.

---

## 7. Outras partes do relatório

### Resumo executivo
É um resumo de **no máximo 1 página** para quem não vai ler o resto: objetivo, métodos (tecnologias, abordagem), resultados e conclusões. Escreve-se **no fim**, quando o resto estiver feito.

### Introdução
Apresenta o tema (stand de carros), os objetivos, o contexto (cadeira de BD) e a **estrutura do documento** ("No capítulo 2 são apresentados…").

### Conclusões
Resumo do que foi feito, **limitações** (o que ficou por fazer), **trabalho futuro** e **vantagens** para o stand.

### Bibliografia (estilo IEEE)
O template usa o formato **IEEE**: autores, título entre aspas, publicação, volume, páginas e data. Para sites/documentação:

> Microsoft, "CREATE TRIGGER (Transact-SQL)," Microsoft Learn. [Online]. Disponível: https://learn.microsoft.com/sql/t-sql/statements/create-trigger-transact-sql. [Acedido: 27-set-2026].

### Anexos
Material extra no fim. É **obrigatório** incluir o **código SQL completo de criação da base de dados** (o `schema.sql`).

---

## 8. Como tudo se liga

```
Requisitos funcionais (2.1)
        │  cada um vira…
        ▼
Casos de utilização + Atores (2.2)
        │  as "coisas" envolvidas viram…
        ▼
Classes UML (3.1)
        │  traduzidas para…
        ▼
Tabelas / Esquema relacional (3.2)  ──►  Regras de negócio → Triggers (3.3)
        │  usadas por…
        ▼
Módulos, formulários e queries SQL (4.1, 4.2)
        │  com acesso definido pelos…
        ▼
Atores → Privilégios de acesso (4.1)
```

**Ordem sugerida de trabalho em grupo:**
1. Definir os **atores** e os **requisitos funcionais/não funcionais**.
2. Desenhar os **casos de utilização**.
3. Desenhar o **diagrama de classes**.
4. Passar para o **esquema relacional** e escrever o `schema.sql`.
5. Definir as **regras de negócio** e implementá-las como triggers.
6. Construir o **protótipo** (Flask) e recolher as **queries** usadas.
7. Escrever introdução, conclusões e, por fim, o resumo executivo.
