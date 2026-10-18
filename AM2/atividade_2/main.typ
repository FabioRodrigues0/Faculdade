#import "@local/ispgaya-relatorio:0.1.0": relatorio

#show: relatorio.with(
    titulo:      "Atividade 2",
    autores:     ("Fábio Rodrigues", "Rodrigo Ribeiro", "Vasco Almeida"),
    numeros:     ("2025111557", "2025106001", "2025104897"),             // nº de aluno por autor
    disciplina:  "Analise Mátematica 2",
    data:        "Maio de 2026",
)

// ── Conteúdo ──────────────────────────────────────────────────────────────────

//#include "conteudo/introducao.typ"
#include "conteudo/desenvolvimento.typ"
//#include "conteudo/conclusao.typ"

// ── Referências bibliográficas ────────────────────────────────────────────────
// #bibliography("biblio.bib", style: "apa", title: "Referências Bibliográficas")

// Local Variables:
// typst-preview--master-file: "/var/home/fabio/Documents/into_sparta_life/02_faculdade/03_trabalhos_praticos/am2/atividade_2/main.typ"
// End:
