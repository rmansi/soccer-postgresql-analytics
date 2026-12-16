"""Build the small sample dataset in data/sample/ from the full cleaned data.

The sample keeps every competition and club, all Premier League games from the
2021-22, 2022-23 and 2023-24 seasons plus every other Arsenal game in those
seasons, and only the rows of the other tables that belong to those games or
to the players in them. It satisfies every foreign key in sql/01_schema.sql.

Usage (from the repository root):
    python scripts/make_sample.py [--cleaned data/cleaned] [--out data/sample]
                                  [--lineups path/to/full/game_lineups.csv]

--lineups lets you take game_lineups from another (complete) copy of the
Kaggle data, for when data/raw/game_lineups.csv was truncated by Excel.
"""
import argparse
from pathlib import Path

import pandas as pd

SEASONS = [2021, 2022, 2023]          # season = the year the season starts (2022 = 2022-23)
LEAGUE = "GB1"                        # Premier League
ARSENAL_CLUB_ID = 11

LINEUP_COLUMNS = ["game_lineups_id", "game_id", "player_id", "club_id", "player_name", "type", "position",
                  "number", "team_captain"]


def main():
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("--cleaned", default="data/cleaned")
    parser.add_argument("--out", default="data/sample")
    parser.add_argument("--lineups", help="CSV with complete game lineups (optional)")
    args = parser.parse_args()
    src, out = Path(args.cleaned), Path(args.out)
    out.mkdir(parents=True, exist_ok=True)

    def read(name):
        return pd.read_csv(src / f"{name}.csv", low_memory=False)

    games = read("games")
    in_seasons = games["season"].isin(SEASONS)
    games = games[in_seasons & ((games["competition_id"] == LEAGUE)
                                | (games["home_club_id"] == ARSENAL_CLUB_ID)
                                | (games["away_club_id"] == ARSENAL_CLUB_ID))]
    game_ids = set(games["game_id"])

    tables = {"competitions": read("competitions"), "clubs": read("clubs"), "games": games}
    for name in ["club_games", "appearances", "game_events"]:
        df = read(name)
        tables[name] = df[df["game_id"].isin(game_ids)]

    if args.lineups:
        lineups = pd.read_csv(args.lineups, low_memory=False)
        lineups = lineups.replace({"Unknown": pd.NA})
        for col in LINEUP_COLUMNS:
            if col not in lineups.columns:
                lineups[col] = pd.NA
        lineups = lineups[LINEUP_COLUMNS]
    else:
        lineups = read("game_lineups")
    tables["game_lineups"] = lineups[lineups["game_id"].isin(game_ids)].drop_duplicates("game_lineups_id")

    player_ids = set(tables["appearances"]["player_id"])
    players = read("players")
    tables["players"] = players[players["player_id"].isin(player_ids)]
    for name in ["player_valuations", "transfers"]:
        df = read(name)
        tables[name] = df[df["player_id"].isin(player_ids)]

    total = 0
    for name, df in tables.items():
        path = out / f"{name}.csv"
        df.to_csv(path, index=False)
        size = path.stat().st_size
        total += size
        print(f"{name:18s} {len(df):>8,} rows  {size / 1e6:6.2f} MB")
    print(f"{'total':18s} {'':>8}       {total / 1e6:6.2f} MB")


if __name__ == "__main__":
    main()
