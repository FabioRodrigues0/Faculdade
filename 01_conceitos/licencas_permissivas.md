---
date: 06-03-2026
tags:
  - tipo/conceito
  - contexto/SO
disciplina:
  - SO
---
# Licenças Permissivas

### Definição

Licenças de [[software_livre]] que permitem a utilização do código em projetos fechados e comerciais, sem obrigação de partilhar modificações.

### Contexto

Preferidas por empresas que querem usar código open-source em produtos proprietários. Oferecem maxima flexibilidade ao utilizador.

### Explicacao

Ao contrario das [[licencas_copyleft]], as licencas permissivas nao "contaminam" o software derivado. Podes pegar em codigo MIT, modifica-lo, e vender como produto fechado sem partilhar nada.

### Licencas Principais

| Licenca | Caracteristicas |
|---------|-----------------|
| MIT | Minimalista, apenas requer atribuicao |
| BSD | Semelhante a MIT, varias versoes |
| Apache 2.0 | Inclui concessao explicita de patentes |
| ISC | Versao simplificada da BSD |

### Requisitos Tipicos

1. **Atribuicao**: manter o aviso de copyright original
2. **Licenca incluida**: distribuir copia da licenca
3. **Sem garantias**: disclaimer de responsabilidade

### Exemplos Praticos

- **macOS/iOS**: Apple usa codigo FreeBSD (BSD) no kernel Darwin
- **Android**: kernel Linux (GPL) mas apps proprietarias por cima
- **React**: biblioteca do Facebook sob licenca MIT
- **Node.js**: runtime JavaScript sob MIT

### Comparacao com Copyleft

| Aspeto | Permissiva | Copyleft |
|--------|------------|----------|
| Uso comercial fechado | Permitido | Proibido |
| Obrigacao de partilhar | Nao | Sim |
| Compatibilidade | Alta | Limitada |
| Controlo do autor | Menor | Maior |

### Relacoes

- [[software_livre]]
- [[licencas_copyleft]]
- [[licenca]]
- [[copyright]]
