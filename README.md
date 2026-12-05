# Nepal 2015 Earthquake: What Made Buildings Vulnerable?

SQL + Python analysis of ~260k surveyed buildings after the 2015 Gorkha earthquake.

## Question
Which building characteristics (materials, height, age, region) were associated with severe (grade 3) damage?

## Key findings
> Fill this in after running the analysis, using your own numbers.

1. [Material finding, e.g. "X% of mud-mortar-stone buildings suffered grade 3 damage vs Y% for engineered RC"]
2. [Floors finding]
3. [Age finding]

![Damage by material](charts/material.png)
![Damage by floors](charts/floors.png)

## Tools
Python, pandas, SQLite, SQL, matplotlib

## Project structure
```
data/raw/                  input CSVs (not committed)
sql/analysis.sql           all queries
src/01_load_to_sqlite.py   loads CSVs into SQLite
src/02_run_analysis.py     runs queries, saves tables and charts
charts/                    output charts
outputs/                   query result tables (CSV)
```

## How to reproduce
1. Download `train_values.csv` and `train_labels.csv` from the
   [DrivenData competition](https://www.drivendata.org/competitions/57/nepal-earthquake/)
   and place them in `data/raw/`.
2. Create an environment and install dependencies:
   ```
   python -m venv .venv
   source .venv/bin/activate      # Windows: .venv\Scripts\activate
   pip install -r requirements.txt
   ```
3. Run:
   ```
   python src/01_load_to_sqlite.py
   python src/02_run_analysis.py
   ```

## Data notes
- `damage_grade`: 1 = low, 2 = medium, 3 = near-complete destruction.
- Age value `995` is a placeholder for very old/historic buildings, so it is reported as its own group.

## Limitations
- Observational data: associations, not causes.
- Some categorical columns and all region IDs are anonymised, so regions cannot be mapped to districts.
- Survey data may not represent all buildings in Nepal.

## Data source & credit
Data from the DrivenData competition "Richter's Predictor: Modeling Earthquake Damage".
Check the competition page for the exact citation and terms of use.
