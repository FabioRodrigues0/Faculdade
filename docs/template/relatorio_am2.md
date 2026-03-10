# Relatório AM2 - {{TITULO}}

**Disciplina:** Análise Matemática II  
**Grupo:** {{ELEMENTOS_GRUPO}}  
**Data:** {{DATA}}

---

## Objetivo

{{OBJETIVO_DO_RELATORIO}}

---

## 1. Definição da Função

**Função escolhida:**

$$f(x,y) = {{FUNCAO}}$$

**Ponto de estudo:** $(a, b) = ({{PONTO_A}}, {{PONTO_B}})$

---

## 2. Determinação do Domínio

### 2.1 Identificação das Restrições

{{RESTRICOES}}

### 2.2 Resolução das Condições

{{RESOLUCAO_CONDICOES}}

### 2.3 Domínio Final

$$D_f = \{(x,y) \in \mathbb{R}^2 : {{CONDICAO_DOMINIO}}\}$$

---

## 3. Interpretação Geométrica

### 3.1 Descrição da Região

{{DESCRICAO_REGIAO}}

### 3.2 Classificação da Região

| Propriedade | Classificação |
|-------------|---------------|
| Aberta/Fechada | {{ABERTA_FECHADA}} |
| Limitada/Ilimitada | {{LIMITADA_ILIMITADA}} |

### 3.3 Esboço da Região

{{ESBOCO_OU_IMAGEM}}

---

## 4. Estudo do Limite

### 4.1 Cálculo do Limite

$$\lim_{(x,y) \to ({{PONTO_A}}, {{PONTO_B}})} f(x,y) = {{RESULTADO_LIMITE}}$$

### 4.2 Estudo por Trajetórias

**Trajetória 1:** $y = {{TRAJETORIA_1}}$

{{CALCULO_TRAJETORIA_1}}

**Trajetória 2:** $y = {{TRAJETORIA_2}}$

{{CALCULO_TRAJETORIA_2}}

### 4.3 Análise Comparativa

{{ANALISE_COMPARATIVA}}

### 4.4 Conclusão sobre Existência do Limite

{{CONCLUSAO_LIMITE}}

---

## 5. Continuidade

### 5.1 Verificação de Continuidade

{{VERIFICACAO_CONTINUIDADE}}

### 5.2 Tipo de Descontinuidade

{{TIPO_DESCONTINUIDADE}}

### 5.3 Redefinição para Continuidade

{{REDEFINICAO_CONTINUIDADE}}

---

## 6. Pseudocódigo

```

```

---

## 7. Extensão Temática - Interpretação Gráfica e Estabilidade Computacional

### 7.1 Representação Gráfica da Superfície

{{DESCRICAO_GRAFICO}}

```tikz
\usepackage{pgfplots}
\pgfplotsset{compat=1.18}

\begin{document}
\begin{tikzpicture}
    \begin{axis}[
        view={45}{30},
        xlabel={$x$},
        ylabel={$y$},
        zlabel={$z$},
        colormap/viridis,
        samples=25,
        domain=-2:2,
        y domain=-2:2,
    ]
        \addplot3[surf, shader=interp] {{{FUNCAO_TIKZ}}};
    \end{axis}
\end{tikzpicture}
\end{document}
```

### 7.2 Comportamento na Fronteira do Domínio

**O que acontece aos valores da função quando o input se aproxima da fronteira?**

{{COMPORTAMENTO_FRONTEIRA}}

**O comportamento é estável ou instável?**

{{ESTABILIDADE}}

**Dificuldades numéricas possíveis:**

{{DIFICULDADES_NUMERICAS}}

### 7.3 Ligação Matemática-Geométrica-Computacional

{{LIGACAO_CONCEITOS}}

---

## 8. Reflexão

{{REFLEXAO}}

---

## Referências

{{REFERENCIAS}}
