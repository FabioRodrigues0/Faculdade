# Manual Estrutural do Vault

Este documento define as regras formais de organização do vault.
Qualquer nova nota deve respeitar estas diretrizes.

---

# 1. Convenção de Nomes de Ficheiros

## 1.1 Padrão Oficial

Os ficheiros devem utilizar:

- snake_case
- Apenas letras minúsculas
- Sem acentos
- Sem caracteres especiais
- Sem espaços
- Apenas caracteres ASCII

### Exemplos válidos

sistema_binario.md  
conversao_entre_bases.md  
metodo_divisoes_sucessivas.md  

### Exemplos inválidos

SistemaBinario.md  
Sistema Binário.md  
sistema-binario.md  
Sistema_Binario.md  

---

# 2. Estrutura de Tags Hierárquicas

As tags seguem estrutura hierárquica com "/".

Formato:

#categoria/subcategoria

---

# 3. Categorias Oficiais de Tags

## 3.1 Área (macro domínio permanente)

Define o domínio do conhecimento.

Exemplos:

#area/matematica  
#area/programacao  
#area/sistemas_digitais  
#area/arquitetura_computadores  

Regra:
Toda nota deve ter pelo menos uma tag #area/*.

---

## 3.2 Conceito (classificação técnica)

Define o tipo de conceito tratado.

Exemplos:

#conceito/sistema_numeracao  
#conceito/conversao_bases  
#conceito/algoritmo  
#conceito/representacao_numerica  

Regra:
Toda nota conceitual deve ter exatamente uma tag principal #conceito/*.

Evitar múltiplas tags conceituais concorrentes.

---

## 3.3 Tipo de Nota

Define a natureza estrutural da nota.

Exemplos:

#tipo/conceito  
#tipo/metodo  
#tipo/exemplo  
#tipo/moc  
#tipo/projeto  

Regra:
Toda nota deve ter uma tag #tipo/*.

---

## 3.4 Contexto Académico

Define onde o conceito foi utilizado.

Exemplos:

#contexto/ACOMP  
#contexto/ISD  

Regra:
Usar apenas quando aplicável.
Contexto nunca substitui conceito.

---

# 4. Relação entre Tags e Links

Tags:
- Servem para filtragem.
- Servem para queries.
- Não substituem relações semânticas.

Links [[Nota]]:
- Representam relação intelectual.
- Criam estrutura de pensamento.
- São obrigatórios entre conceitos relacionados.

Regra:
Conceitos relacionados devem estar ligados via links internos.

---

# 5. Granularidade (Atomicidade)

Cada nota deve conter:

- Um conceito principal
- Uma definição clara
- Relações com outras notas

Evitar:
- Notas excessivamente longas
- Mistura de múltiplos conceitos centrais
- Conteúdo de disciplina misturado com conceito

---

# 6. Disciplina não é conceito

ACOMP e ISD são contextos.
Nunca devem substituir classificação conceitual.

Errado:

#conceito/ACOMP  

Correto:

#conceito/conversao_bases  
#contexto/ACOMP  

---

# 7. Escalabilidade

A estrutura deve permitir:

- Crescimento de 10+ anos
- Integração futura com automações
- Uso com Dataview
- Exportação via Git

Qualquer alteração estrutural deve manter compatibilidade com estas regras.

---

# 8. Regra de Consistência

Um agent pode validar o vault verificando:

1. Todos os ficheiros seguem snake_case?
2. Todas as notas possuem pelo menos:
   - #area/*
   - #tipo/*
3. Existe apenas uma tag #conceito/* por nota conceitual?
4. Contexto está separado de conceito?
5. Não existem tags soltas sem hierarquia?
6. Notas conceituais possuem links para conceitos relacionados?

Se alguma destas regras falhar, a estrutura não está consistente.