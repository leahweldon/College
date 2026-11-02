# Exercise 03 - Irish Registration-Plate Lexer

**Source:** [`Plates.l`](Plates.l)

A Flex specification for matching Irish-style vehicle registration strings and calculating an approximate age from the encoded year. It distinguishes two-digit and three-digit year-prefix formats and checks county-code patterns.

## Implementation

- Regular-expression macros define year, county and serial-number patterns.
- Rule actions inspect the year digits and print an age or `INVALID`.
- A constant `CURRENT_YEAR = 2024` reflects the original submission period.

This is an archival example of lexer-driven validation, not a current or authoritative Irish registration validator. In particular, year handling is fixed to 2024.

## Retained results

A [CodeMark screenshot](../../Evidence/registration-plates-codemark-results.png) includes an indication that the shown attempt received **100%**.

## Running

The source is provided for inspection and study.
