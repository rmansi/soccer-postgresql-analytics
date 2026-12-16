# Soccer Analytics - PostgreSQL Database System

> A 10-table PostgreSQL database built from Transfermarkt data (1.7M appearances, 1M match events, 74K games), with 20 analytical SQL queries, including Arsenal's 2022-23 season, and a measured look at what indexing actually does to query time.

**Stack:** PostgreSQL 16 · SQL (DDL, `\copy`, window/aggregate queries, `EXPLAIN ANALYZE`) · Python/pandas (data cleaning) · Docker Compose
**Domain:** Databases · SQL · Query optimization · Sports analytics

---

## Quick start
Requires Docker. This loads a 9 MB sample (every club and competition, plus all Premier League games from 2021-22 to 2023-24 and every Arsenal game in those seasons) and runs the queries:

```bash
git clone https://github.com/rmansi/soccer-postgresql-analytics.git
cd soccer-postgresql-analytics
docker compose up -d                       # creates the schema, loads data/sample, builds indexes
bash scripts/run_queries.sh                # runs every query in sql/queries
docker compose exec db psql -U postgres -d soccer -f /sql/queries/q19_arsenal_2022_23_league_record.sql
```

Without Docker, using your own PostgreSQL:
```bash
createdb soccer
psql -d soccer -f sql/01_schema.sql
psql -d soccer -v data_dir=data/sample -f sql/02_load.sql
psql -d soccer -f sql/03_indexes.sql -f sql/04_analyze.sql
```

**Tested:** the schema, load script, indexes and all 20 queries ran on PostgreSQL 16 with the sample data. The full data and `docker compose up` itself have not been run yet.

## Data
[Kaggle "Player Scores" dataset](https://www.kaggle.com/datasets/davidcariboo/player-scores) (Transfermarkt), 10 tables:

| Table | Full data rows | Sample rows | Primary key |
|---|---|---|---|
| competitions | 44 | 44 | competition_id |
| clubs | 439 | 439 | club_id |
| players | 32,597 | 1,045 | player_id |
| games | 73,917 | 1,165 | game_id |
| club_games | 147,816 | 2,330 | (game_id, club_id) |
| appearances | 1,703,650 | 33,779 | appearance_id |
| game_events | 1,033,398 | 16,367 | game_event_id |
| game_lineups | 1,048,558* | 34,120 | game_lineups_id |
| player_valuations | 496,590 | 22,996 | (player_id, valuation_date) |
| transfers | 79,606 | 7,695 | (player_id, transfer_date, from_club_id, to_club_id) |

\* The local copy of `game_lineups.csv` had been opened and re-saved in Excel, which cut it at Excel's 1,048,576-row limit (it only reaches 2018). The sample's lineups come from a complete earlier download. Re-download the file from Kaggle before building the full database.

**Full data:** download the Kaggle CSVs into `data/raw/`, run `notebooks/cleaning-data-script.ipynb` (about 1 minute; writes `data/cleaned/`), then start the database with `SOCCER_DATA=./data/cleaned docker compose up -d`. `scripts/make_sample.py` rebuilds `data/sample/` from the cleaned data.

**Cleaning** (`notebooks/cleaning-data-script.ipynb`): keeps the columns in the schema, removes duplicate rows and rows with a missing or duplicate primary key, converts ids to integers and dates to ISO format, and removes the 23 rows that would break a foreign key (6 appearances of unknown players, 17 lineups of unknown games). Missing values stay NULL. The original version filled them with `0` or `"Unknown"`, which created fake ids and names.

## Schema
```mermaid
erDiagram
    competitions ||--o{ clubs : "domestic league"
    competitions ||--o{ games : hosts
    competitions ||--o{ appearances : in
    clubs ||--o{ players : "current club"
    clubs ||--o{ player_valuations : "club at valuation"
    games ||--o{ club_games : "2 rows per game"
    games ||--o{ appearances : has
    games ||--o{ game_events : has
    games ||--o{ game_lineups : has
    players ||--o{ appearances : makes
    players ||--o{ player_valuations : valued
    players ||--o{ transfers : transferred

    competitions {
        varchar competition_id PK
        text name
        text country_name
    }
    clubs {
        int club_id PK
        text name
        varchar domestic_competition_id FK
    }
    players {
        int player_id PK
        text name
        date date_of_birth
        int current_club_id FK
        bigint market_value_in_eur
    }
    games {
        int game_id PK
        varchar competition_id FK
        int season
        date date
        int home_club_id
        int away_club_id
    }
    club_games {
        int game_id PK, FK
        int club_id PK
        text hosting
        smallint is_win
    }
    appearances {
        text appearance_id PK
        int game_id FK
        int player_id FK
        int player_club_id
        int goals
        int assists
    }
    game_events {
        text game_event_id PK
        int game_id FK
        text type
        int player_id
    }
    game_lineups {
        text game_lineups_id PK
        int game_id FK
        int player_id
    }
    player_valuations {
        int player_id PK, FK
        date valuation_date PK
        int current_club_id FK
    }
    transfers {
        int player_id PK, FK
        date transfer_date PK
        int from_club_id PK
        int to_club_id PK
    }
```

Every foreign key the data supports is enforced. References to clubs and players **outside** the `clubs` and `players` tables are not enforced, because Transfermarkt only profiles 439 clubs: for example, 17% of games involve a home club that isn't in `clubs`, and 64% of transfers come from one. `sql/01_schema.sql` lists the share for each reference.

## Queries
All in `sql/queries/`, each with a comment saying what it answers.

| | Question |
|---|---|
| q01 | Top players by an event-based performance rating per appearance |
| q02 | Goals per 90 minutes |
| q03 | Highest-scoring competitions |
| q04 | A player's market value history (Bukayo Saka) |
| q05 | Clubs with the most appearances |
| q06 | Clubs by average player market value |
| q07 | Top scorers in a single competition |
| q08 | Most red and yellow cards, from match events |
| q09 | Best home win percentage |
| q10 | Win rate by formation |
| q11 | Best single-season goal tallies |
| q12 | Biggest market value swings |
| q13 | Highest-scoring one-goal games |
| q14 | Managers by win percentage |
| q15 | Most valuable current squads |
| q16 | Most goals scored before turning 21 |
| q17 | Goals + assists per game |
| q18 | Disciplinary record |
| q19 | **Arsenal 2022-23 Premier League record**, home and away |
| q20 | **Arsenal 2022-23 top goal contributors**, all competitions |

The sample data matches Arsenal's real 2022-23 league season: 38 played, 26 won, 6 drawn, 6 lost, 88 goals for, 43 against, 84 points.

**Bugs fixed in the original queries:**
- **Event classification:** events were matched by text in the description, which went wrong in several ways:
  - `'%red%'` counted 8,293 penalty shoot-out kicks described as "Scored" as red cards.
  - `'%card%'` missed 8,538 second-yellow cards.
  - `'%shootout%'` never matched anything.
  - Own goals were credited to the scorer.

  Queries now use the `type` column (Goals, Cards, Substitutions, Shootout), which the original cleaning had dropped.
- **Grouping by name:** players were grouped by name instead of `player_id`, so namesakes were merged.
- **Name trimming:** `TRIM(BOTH 'Unknown ' FROM name)` strips any of those *letters* from both ends of a name, not the word.
- **Club attribution:** club statistics used each player's *current* club, crediting past appearances and valuations to the wrong club.
- **Age:** "under 21" was measured against today's date instead of the date of the game.

## Indexing and performance
`sql/03_indexes.sql` adds 17 B-tree indexes: on foreign keys and join columns, a composite `games(competition_id, season)`, and `game_events(type)`. Indexes made redundant by the new primary keys were removed.

The project report benchmarked **Query 1** (`sql/benchmark/query1.sql`: the top single-game goal tallies with opponents, joining `appearances` to `games` and `clubs` twice) on the full data with `EXPLAIN ANALYZE`:

| | Before indexes | After statistics + indexes |
|---|---|---|
| Execution time | 1,058.9 ms | 935.7 ms |
| Planning time | 2.0 ms | 39.1 ms |
| Planner's estimated cost | 102,824 | 11,085 |

**Result:** indexes cut the planner's cost estimate about 9×, but execution time only improved by about 12%. The plans in the report show why:
- **`MIN(goals)` subquery:** this improved a lot. Before, it needed a parallel sequential scan of all 1.7M appearances (about 187 ms). After, it is a single index-only lookup (0.6 ms).
- **Main part of the query:** before, it scanned `appearances` and sorted it with a merge sort that spilled to disk. After, it reads `appearances` backwards through the `goals` index. That avoids the sort, but `goals` is not selective (most values are 0 or 1), so the scan still visits a large part of the table through random index lookups (about 900 ms).
- **What would help more (not measured):** the `GROUP BY` on ten columns is unnecessary for "top 10 goal tallies". Rewriting the query, or using an index on `(goals DESC, player_name, date)`, would likely do more than any single-column index.

These numbers come from one run each, on the original schema without primary keys.

On the **sample data**, `scripts/benchmark.py` measured Query 1 at a median of **17.0 ms without the secondary indexes and 0.7 ms with them** (11 runs each). The sample has only about 2% of the appearances, so this is not comparable with the report's full-data numbers above. `scripts/benchmark.py` re-runs any query 11 times with and without the indexes (`EXPLAIN (ANALYZE, BUFFERS)`) and reports medians:
```bash
python scripts/benchmark.py                                   # Query 1
python scripts/benchmark.py --query sql/queries/q19_arsenal_2022_23_league_record.sql
```

## Project structure
```
├── docker-compose.yml           # PostgreSQL 16, loads sql/0*.sql and the data on first start
├── sql/
│   ├── 01_schema.sql            # 10 tables, primary and foreign keys
│   ├── 02_load.sql              # \copy from a data folder
│   ├── 03_indexes.sql
│   ├── 04_analyze.sql
│   ├── queries/                 # q01-q20 analysis queries
│   └── benchmark/query1.sql     # the query benchmarked in the report
├── data/
│   ├── sample/                  # 9 MB sample, committed
│   ├── raw/                     # Kaggle CSVs (not committed)
│   └── cleaned/                 # full cleaned data (not committed)
├── notebooks/cleaning-data-script.ipynb
├── scripts/
│   ├── make_sample.py
│   ├── check_csv_types.py       # checks CSVs against the schema's column types
│   ├── benchmark.py
│   └── run_queries.sh
└── Project Report.pdf
```

## My role
Responsible for **data preparation, ER diagram design, and dataset import** (CIS 556 Database Systems, team of 3).
