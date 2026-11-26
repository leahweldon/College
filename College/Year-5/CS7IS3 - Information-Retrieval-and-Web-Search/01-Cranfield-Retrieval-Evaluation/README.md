<sub>[← CS7IS3 · Information Retrieval and Web Search](../README.md) · [Year 5](../../README.md)</sub>

# Assignment 01 · Cranfield Retrieval Evaluation

**Individual coursework · CS7IS3 · October 2025**

Does BM25 really outperform classic TF-IDF when everything else is held constant? This assignment built a Lucene search system for the Cranfield collection (1,400 aeronautical abstracts, 225 queries) and compared the two ranking models under identical indexing, analysis and query processing.

## Approach

- **Indexing:** Cranfield's `.I`, `.T`, `.A` and `.W` records parsed into Lucene documents with id, title, author and text fields.
- **Analysis:** Lucene's `EnglishAnalyzer` (tokenisation, stopword removal, Porter stemming), used for both documents and queries.
- **Queries:** all 225 queries parsed across the title and text fields, with title matches boosted ×2 and special characters escaped.
- **Ranking:** `BM25Similarity` (k1 = 1.2, b = 0.75) against `ClassicSimilarity` (vector-space TF-IDF), each retrieving the top 50 documents per query.
- **Evaluation:** TREC-format runs scored with `trec_eval` 9.0.7.
- **Stack:** Java 21, Maven and Apache Lucene 10.3.0 on an Ubuntu VM.

## Results

| Model | MAP | P@5 | P@10 |
|---|---:|---:|---:|
| **BM25** | **0.2834** | **0.3182** | **0.2316** |
| Classic TF-IDF | 0.2575 | 0.2844 | 0.2044 |

BM25 won on every metric. Its term-frequency saturation stops repeated terms from dominating the score, and its length normalisation removes TF-IDF's bias towards longer abstracts, which matters for Cranfield's short, technical queries.

## What came next

The report closed by proposing three extensions: tuning k1 and b, adding pseudo-relevance feedback and evaluating with nDCG. All three became central to the group project, [Query Potter](https://github.com/leahweldon/Query-Potter), where tuned BM25 and pseudo-relevance feedback lifted MAP by 55% on a much larger TREC news collection.

## Report

**[Read the full report (PDF)](Cranfield-Lucene-Evaluation-Report.pdf)**

The code was demonstrated live on a course VM as the assignment required, and wasn't kept after the module; the report covers the method and results in full.

---

<sub>[← Back to Information Retrieval and Web Search](../README.md) · [Year 5](../../README.md)</sub>
