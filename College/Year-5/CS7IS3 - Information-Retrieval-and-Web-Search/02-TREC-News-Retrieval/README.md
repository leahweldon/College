<sub>[← CS7IS3 · Information Retrieval and Web Search](../README.md) · [Year 5](../../README.md)</sub>

# Assignment 02 · TREC News Retrieval

**Query Potter and the Order of the Index · Group 27 · December 2025**

A five-person project to build and evaluate a Lucene search engine over four TREC news collections, answering 50 TREC topics with 1,000 ranked documents each.

**[Source code on GitHub](https://github.com/leahweldon/Query-Potter)** · **[Architecture](https://github.com/leahweldon/Query-Potter/blob/main/docs/ARCHITECTURE.md)** · **[Evaluation](https://github.com/leahweldon/Query-Potter/blob/main/docs/EVALUATION.md)**

## What we built

- **Parsers** for the *Financial Times*, *Federal Register*, *FBIS* and *LA Times* collections, mapping inconsistent SGML into one schema
- **Configurable analysis and ranking:** `EnglishAnalyzer` with an extended stopword list, BM25 or a Dirichlet language model, all switchable from the CLI
- **Seven query strategies**, from title-only to ensembles combining cleaned narratives, phrase matching and pseudo-relevance feedback
- **Reciprocal Rank Fusion** to combine complementary queries without comparing raw Lucene scores
- **A parallel evaluation mode** that scores every query and parser combination in one run

## Results

| Configuration | MAP | P@20 | nDCG@20 |
|---|---:|---:|---:|
| Title only (baseline) | 0.2437 | 0.422 | 0.4304 |
| Title + description | 0.2970 | 0.482 | 0.5183 |
| Title + description + cleaned narrative | 0.3162 | 0.506 | 0.5498 |
| Multi-query RRF | 0.3029 | 0.498 | 0.5446 |
| PRF ensemble | 0.3244 | 0.496 | 0.5474 |
| **Final system** | **0.3773** | **0.578** | **0.6460** |

*BM25 (k1 = 0.5, b = 1.0) on the 25 topics with relevance judgements (401–425).*

## Key findings

1. **Query design beat model choice.** Restructuring queries moved MAP far more than tuning BM25 or switching to a language model.
2. **Narratives need filtering.** TREC narratives describe what is *not* relevant as often as what is; removing those sentences turned a harmful signal into a helpful one.
3. **Pseudo-relevance feedback gave the biggest gain**, but only with conservative limits on feedback documents and expansion terms.

## My contribution

My focus was retrieval and query optimisation. I implemented pseudo-relevance feedback and phrase matching, the title/description/narrative query modes with narrative cleaning, command-line BM25 parameter tuning, and the multi-scale title weighting used in the final system, and I ran the topic-level tuning and per-topic diagnostics. I also kept the team's project journal and contributed to the paper's methodology sections.

**Team:** Sam Taylor · Sai Ruthwik Thummurugoti · Tanya Tiwari · Leah Weldon · Pranjal Yadav. See the [contributions record](https://github.com/leahweldon/Query-Potter/blob/main/CONTRIBUTIONS.md) for each member's role.

## Research paper

**[Query Potter and the Order of the Index: A Lucene-Based Retrieval System (PDF)](Query-Potter-Group-27-Report.pdf)**

The five-page paper covers the system design, experimental setup, results, ablation and discussion.

---

<sub>[← Back to Information Retrieval and Web Search](../README.md) · [Year 5](../../README.md)</sub>
