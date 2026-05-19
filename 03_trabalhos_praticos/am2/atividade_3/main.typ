#import "@local/ispgaya-relatorio:0.1.0": relatorio

#show: relatorio.with(
    titulo:      "atividade_3",
    autores:     ("Fábio Rodrigues", "Rodrigo Ribeiro", "Vasco Almeida"),
    numeros:     ("2025111557", "2025106001", "2025104897"),
    disciplina:  "AM2",
    data:        "Maio de 2026",
)

// ── Conteúdo ──────────────────────────────────────────────────────────────────

#include "conteudo/introducao.typ"
#include "conteudo/desenvolvimento.typ"
#include "conteudo/conclusao.typ"

// ── Referências bibliográficas ────────────────────────────────────────────────
// #bibliography("biblio.bib", style: "apa", title: "Referências Bibliográficas")
