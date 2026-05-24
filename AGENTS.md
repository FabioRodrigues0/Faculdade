# AGENTS.md

## Contexto

Este repositorio e um arquivo de faculdade organizado para notas, materiais,
testes e trabalhos praticos. O utilizador usa Obsidian para notas Markdown e
mantem trabalhos de varias disciplinas no mesmo repositorio.

Responde e escreve conteudo em Portugues de Portugal, salvo pedido em contrario.
Usa UTF-8 para suportar acentos e `ç`. Para nomes de ficheiros, prefere ASCII e
evita acentos.

## Estrutura

- `00_aulas/`: apontamentos de aulas por disciplina.
- `01_conceitos/`: notas conceituais e resumos transversais.
- `02_materiais/`: materiais fornecidos ou consultados, incluindo PDFs.
- `03_trabalhos_praticos/`: projetos, fichas, relatorios e codigo.
- `99_testes/`: testes, simulacoes, preparacao e correcoes.

As subpastas usam abreviaturas de disciplinas, por exemplo `am1`, `am2`, `amp`,
`pc`, `si`, `so`, `fis`, `isd`, `alg` e `acomp`.

Se existir um ficheiro `DISCIPLINA.md` dentro da pasta relevante, consulta-o
antes de gerar testes, corrigir exercicios, resumir materia ou alterar
convencoes da disciplina. Esse ficheiro pode conter o nome completo da
disciplina, professor, conteudo programatico, estilo de avaliacao e preferencias
recorrentes do utilizador.

## Convencoes de Markdown e Obsidian

- Mantem ficheiros `.md` compativeis com Obsidian.
- Usa callouts quando fizer sentido: `> [!info]`, `> [!note]-`,
  `> [!important]`, `> [!warning]`.
- Usa formulas em LaTeX inline `$...$` ou bloco `$$...$$`.
- Usa checkboxes `- [ ]` e `- [x]` para tarefas.
- Usa links internos `[[nome_do_ficheiro]]` quando forem uteis.
- Usa blocos `mermaid` para diagramas quando melhorarem a explicacao.
- Usa tabelas Markdown padrao.
- Ao criar novo conteudo, procura primeiro material semelhante para evitar
  duplicacao.

## Trabalhos Praticos

- Preserva a estrutura e nomes ja usados em cada trabalho.
- Para relatorios Typst, segue o estilo local dos ficheiros `.typ` existentes.
- Nao regeneres PDFs ou artefactos binarios sem necessidade explicita.
- Quando alterares codigo, mantem a solucao simples e alinhada com o nivel da
  unidade curricular.
- Ficheiros de material de aula devem ficar na area de materiais/aulas
  correspondente; ficheiros de testes e simulacoes devem ficar na area de testes
  correspondente, respeitando a estrutura atual do repositorio.

## Python

- Se existir `pyproject.toml`, usa as ferramentas configuradas nele.
- Prefere funcoes pequenas, nomes claros e codigo legivel para contexto
  academico.
- Evita dependencias novas salvo necessidade clara.
- Quando houver testes ou comandos de validacao no projeto especifico, corre-os
  depois de alterar codigo.

## Git e ficheiros locais

- O repositorio pode ter alteracoes locais do utilizador. Nao as revertas.
- Ignora alteracoes nao relacionadas com a tarefa atual.
- Antes de editar, identifica o ficheiro certo e segue o padrao da pasta.
- Nao movas nem renomeies materiais de aula, PDFs ou entregaveis sem pedido
  explicito.

## Respostas e estudo

- Para explicacoes teoricas, privilegia clareza, exemplos curtos e passos
  verificaveis.
- Para correcoes de testes ou exercicios, indica o que esta certo, o que falta e
  a solucao esperada.
- Para simulacoes de teste, replica o estilo e estrutura observados nos testes ou
  materiais da disciplina quando existirem.
- Ao criar simulacoes, usa cotacoes coerentes, espacos para resposta quando
  fizer sentido e callouts colapsaveis de Obsidian, por exemplo
  `> [!note]- Espaco para resposta`.
- Ao corrigir respostas, compara com o estilo esperado pelo professor quando
  houver material suficiente; indica a solucao correta com justificacao.
