# Validate a result before ranking

**Robotics competitions** · [Watch the animated Workbench lesson](https://originchaindb.com/university/#3709) · [Market Store](https://originchaindb.com/university/animated/market-store/index.html#validate-a-result-before-ranking)

**Which robot wins after review?** A contest has a high score that judges set aside and a tie between the two accepted runs. The leaderboard needs both a rule and a tie breaker.

First clear the table of invalid attempts. Now compare points, and use the clock only when points match.

## Get the project

Use Python 3.12. The included sample is fictional. You can start with the offline preview without credentials.

```sh
git clone https://github.com/originchaindb/example-validate-a-result-before-ranking.git
cd example-validate-a-result-before-ranking
python3 -m venv .venv
source .venv/bin/activate
python run.py --check
```

On Windows activate the environment with `.venv\Scripts\Activate.ps1`. The preview uses SQLite in memory. For the actual OriginChainDB exercise, continue below.

## Sample data

The editable input is [sample.json](sample.json). Each row has a unique `id`.

| id | points | valid | seconds |
| --- | --- | --- | --- |
| A | 90 | 0 | 12 |
| B | 80 | 1 | 19 |
| C | 80 | 1 | 16 |

## Connect OriginChainDB

1. Create or choose a **development** database in [OriginChainDB](https://originchaindb.com/). Open **Connect** and copy its complete HTTPS database URL. Use a database access token that can create, insert into and read the sample table. Leave production data out of the exercise.
2. In a Bash or Zsh terminal, install the [Python SDK](https://github.com/originchaindb/originchaindb-python) and set the connection for this session. Paste the token at the hidden prompt. Keep it out of files and source control.

```sh
python -m pip install -r requirements.txt
export OC_URL='https://replace-with-the-database-address-from-Connect'
printf 'Database token > '
read -rs OC_TOKEN
echo
export OC_TOKEN
python run.py --live --load --check
```

3. The first load creates `unishop.robots` and inserts the sample. Rerun with `python run.py --live --check` to read it without loading again. If a load fails partway, inspect that table first and start the exercise in a fresh sandbox. The script never drops an existing table.
4. To follow along in Workbench instead, open SQL and run [workbench.sql](workbench.sql) one statement at a time. Skip CREATE and INSERT if the sample already exists.

## Read the results

### 1. Inspect the data

```sql
SELECT id, points, valid
FROM unishop.robots
ORDER BY points DESC, id;
```

The raw list puts A on top with ninety. Look at its zero flag before announcing a winner.

### 2. Answer the question

```sql
SELECT id, points, seconds
FROM unishop.robots
WHERE valid = 1
ORDER BY points DESC, seconds LIMIT 1;
```

Keep approved runs. B and C both score eighty, so sixteen seconds beats nineteen. C wins our practice contest.

```json
[
  {
    "id": "C",
    "points": 80,
    "seconds": 16
  }
]
```

[expected.json](expected.json) contains both results captured on OriginChainDB. The check compares row values and counts without requiring a particular display order.


## Try a change

Try making A valid. The time rule should never push a lower score ahead of a higher one.

Edit a local copy of `sample.json` and run `python run.py`. Leave off `--check` when you change the input. For a new connected run, use a fresh development database. Clear the terminal variables when you finish with `unset OC_TOKEN OC_URL`.
