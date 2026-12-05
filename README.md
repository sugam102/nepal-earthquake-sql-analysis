# Nepal 2015 Earthquake: What Made Buildings Vulnerable?

SQL + Python analysis of ~260k surveyed buildings after the 2015 Gorkha earthquake.

## Question
Which building characteristics (materials, height, age, region) were associated with severe (grade 3) damage?

## Key findings
1. **Material mattered most.** 38.2% of buildings with mud-mortar-stone
   suffered grade 3 damage, and 37.2% of adobe/mud buildings. Engineered
   reinforced concrete had only 1.8%, about 21 times lower. Cement-mortar brick
   (5.6%) and non-engineered RC (12.7%) also did far better than mud-based
   construction.
2. **Height was not a simple "taller = worse".** Severe damage rose from 26.4%
   (1 floor) to 32.0% (2 floors) and peaked at 44.2% for 3 floors, then fell
   for taller buildings (24.8% at 4 floors, 11.0% at 6). Buildings above 6
   floors are very few (under 40 each), so those numbers are not reliable.
3. **Newer buildings did better.** Buildings aged 0-10 years had 27.7% severe
   damage, versus 36-39% for buildings older than 10 years. The rate does not
   keep rising with age after about 30 years.

Note: material groups overlap, since one building can have several superstructure
materials, so the group sizes add up to more than the total number of buildings.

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
DrivenData. (2019). Richter's Predictor: Modeling Earthquake Damage.
Retrieved [Month Day, Year] from https://www.drivendata.org/competitions/57/nepal-earthquake

The raw data is not included in this repository, per DrivenData's terms (no redistribution). Download it from the link above.
