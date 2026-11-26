<sub>[← Year 5](../README.md) · [All years](../../../README.md)</sub>

# CS7IS3 · Information Retrieval and Web Search

**Trinity College Dublin · Year 5 · 2025–26**  

**Apache Lucene · Java · BM25 · TF-IDF · Pseudo-Relevance Feedback · Rank Fusion · TREC Evaluation**

How do text analysis, query formulation and ranking models affect which documents a search engine returns, and how do you measure it properly?

This module answers that question in two steps: an individual study comparing ranking models on the classic Cranfield collection, followed by a five-person group project building a full search engine for TREC news retrieval.

---

## Featured project: Query Potter

[![Query Potter and the Order of the Index](assets/query-potter.png)](https://github.com/leahweldon/Query-Potter)

### A Lucene search engine for TREC news retrieval

**Query Potter and the Order of the Index** (Group 27) indexes four TREC news collections, the *Financial Times*, *Federal Register*, *Foreign Broadcast Information Service* and *Los Angeles Times*, and ranks documents for 50 TREC topics. The work centred on query formulation: field-aware weighting, narrative cleaning, pseudo-relevance feedback and Reciprocal Rank Fusion on top of tuned BM25.

| Configuration | MAP | P@20 | nDCG@20 |
|---|---:|---:|---:|
| Title-only baseline | 0.2437 | 0.422 | 0.4304 |
| Title + description + cleaned narrative | 0.3162 | 0.506 | 0.5498 |
| **Final system** | **0.3773** | **0.578** | **0.6460** |

*Evaluated on the 25 topics with relevance judgements (401–425). A +55% MAP improvement over the baseline, almost entirely from query design rather than the choice of ranking model.*

The source code lives in its own repository, with full commit history, architecture notes and evaluation details:

**[Explore Query Potter on GitHub](https://github.com/leahweldon/Query-Potter)** · **[Read the Group 27 paper](02-TREC-News-Retrieval/Query-Potter-Group-27-Report.pdf)**

## My contribution

My focus was retrieval and query optimisation. I implemented pseudo-relevance feedback and phrase matching, the title/description/narrative query modes with narrative cleaning, command-line BM25 parameter tuning, and the multi-scale title weighting used in the final system, and I ran the topic-level tuning and per-topic diagnostics. I also kept the team's project journal and contributed to the paper's methodology sections.

Query Potter was built by **Sam Taylor, Sai Ruthwik Thummurugoti, Tanya Tiwari, Leah Weldon and Pranjal Yadav**; see the [contributions record](https://github.com/leahweldon/Query-Potter/blob/main/CONTRIBUTIONS.md) for the whole team's roles.

---

## Coursework

| Assignment | Focus | Deliverable |
|---|---|---|
| **[01 - Cranfield Retrieval Evaluation](01-Cranfield-Retrieval-Evaluation/README.md)** | Individual study comparing BM25 and TF-IDF in Lucene | [Research report](01-Cranfield-Retrieval-Evaluation/Cranfield-Lucene-Evaluation-Report.pdf) |
| **[02 - TREC News Retrieval](02-TREC-News-Retrieval/README.md)** | Group 27's search engine: indexing, query generation, PRF and rank fusion | [Group research paper](02-TREC-News-Retrieval/Query-Potter-Group-27-Report.pdf) · [Source code](https://github.com/leahweldon/Query-Potter) |

### From Assignment 1 to Assignment 2

The Cranfield study ended by proposing three next steps: tuning BM25's parameters, adding pseudo-relevance feedback and evaluating with nDCG. Query Potter did all three, on a collection several hundred times larger.

| Assignment 1 · Cranfield | MAP | P@5 | P@10 |
|---|---:|---:|---:|
| **BM25** | **0.2834** | **0.3182** | **0.2316** |
| Classic TF-IDF | 0.2575 | 0.2844 | 0.2044 |

---

## Methods and skills

| Area | Topics covered |
|---|---|
| **Indexing** | Inverted indexes, field-aware document representation, parsing heterogeneous SGML collections |
| **Text processing** | Tokenisation, stopword filtering, Porter stemming, topic-field parsing |
| **Ranking models** | BM25 (including parameter tuning), classic TF-IDF, Dirichlet-smoothed language models |
| **Query formulation** | Multi-field weighting, narrative cleaning, phrase matching, pseudo-relevance feedback, Reciprocal Rank Fusion |
| **Evaluation** | TREC run files, `trec_eval`, MAP, P@k, nDCG@20, per-topic analysis |
| **Research practice** | Controlled experiments, academic report writing, collaborative development with Git |

## Folder structure

```text
CS7IS3 - Information-Retrieval-and-Web-Search/
├── README.md
├── PROVENANCE.md
├── assets/
│   └── query-potter.png
├── 01-Cranfield-Retrieval-Evaluation/
│   ├── README.md
│   └── Cranfield-Lucene-Evaluation-Report.pdf
└── 02-TREC-News-Retrieval/
    ├── README.md
    └── Query-Potter-Group-27-Report.pdf
```

---

## Academic context

**Module:** CS7IS3 · Information Retrieval and Web Search  
**Institution:** Trinity College Dublin  
**Programme:** Integrated Master's in Computer Science  
**Academic Year:** 2025–2026  
**Level:** Year 5

Assignment 1 is individual work. Assignment 2 is a five-person group project, with all contributors credited. The TREC and Cranfield collections, relevance judgements and course materials are not redistributed.

For further details, see [Provenance and attribution](PROVENANCE.md).

---

<sub>[← Back to Year 5](../README.md) · [All years](../../../README.md)</sub>
