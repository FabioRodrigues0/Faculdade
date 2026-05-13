#import "@local/ispgaya-relatorio:0.1.0": relatorio

#show: relatorio.with(
  titulo:      "atividade_1",
  subtitulo:   "",                      // apagar se não usar
  autores:     ("Fábio Rodrigues"),
  numeros:     ("000000",),             // nº de aluno por autor
  disciplina:  "Disciplina",
  orientador:  "",            // apagar se não tiver orientador
  data:        "Maio de 2026",
)

// ── Conteúdo ──────────────────────────────────────────────────────────────────

#include "conteudo/introducao.typ"
#include "conteudo/desenvolvimento.typ"
#include "conteudo/conclusao.typ"

// ── Referências bibliográficas ────────────────────────────────────────────────
// #bibliography("biblio.bib", style: "apa", title: "Referências Bibliográficas")
