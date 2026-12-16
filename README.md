# PRSQL-01 — IMDb Movies SQL Analysis

## Project overview
This project analyses movie and director records using MySQL and SQL. It addresses the 13 problem queries in the PRSQL-01 IMDb Movies assignment.

## Tools
- MySQL
- MySQL Workbench
- SQL

## Database tables
- `movies`
- `directors`

The tables are joined using `movies.director_id = directors.ID`.

## SQL concepts used
`SELECT`, `WHERE`, `IN`, `LIKE`, `COUNT`, `ORDER BY`, `ASC`, `DESC`, `LIMIT`, `INNER JOIN`, `GROUP BY`, `SUM`, and `STR_TO_DATE`.

## Project files
- `PRSQL-01_IMDb_Movies_SQL_Project.sql` — SQL queries for questions (a)–(m).
- `Data_Exports/` — CSV outputs for all 13 questions.
- `Documentation/` — editable Word report and PDF report.

## Key findings
- 47 movie records in the Movies table.
- 150 female-director records (`Gender = 1`).
- 173 director names beginning with S.
- Jurassic World was the most popular movie in the returned top-three results.
- Avatar had the highest revenue among the returned top-three movies.
- Question (j), as confirmed by the trainer, ranks movies since 1 January 2000 by vote count; Avatar returned 11,800 votes.
- Peter Jackson, Sam Raimi, and Gore Verbinski tied at three movies each.
- James Cameron had the highest total revenue in the director analysis.

## Notes
- The database schema provided for this task does not contain an awards field. Question (j) was therefore implemented using `vote_count` as confirmed by the trainer.
- Brenda Chapman is present in the Directors table, but no movie row in the supplied dataset matched her director ID.
- Do not add database passwords or private connection credentials to this repository.
- Publish the CSV exports only if the dataset/provider permits redistribution. Otherwise keep them in a private repository or omit them from a public repository.
