from getpass import getpass
from pathlib import Path
import pandas as pd
from sqlalchemy import create_engine, URL

RAW, OUT = Path("data/raw"), Path("data/clean")
OUT.mkdir(parents=True, exist_ok=True)

# 1. Extract: read the files and add column names
COLS = ["age","workclass","fnlwgt","education","education_num",
        "marital_status","occupation","relationship","race","sex",
        "capital_gain","capital_loss","hours_per_week",
        "native_country","income"]

def extract(name, skip=0):
    return pd.read_csv(RAW / name, names=COLS, skiprows=skip,
                       skipinitialspace=True, na_values="?")

# 2. Clean
def clean(df):
    df = df.copy()
    df["income"] = df["income"].str.rstrip(".")
    cols = ["workclass", "occupation", "native_country"]
    df[cols] = df[cols].fillna("Unknown")
    return df.drop(columns=["education", "fnlwgt"])

train = clean(extract("adult.data").drop_duplicates())
test = clean(extract("adult.test", skip=1))

for df in (train, test):
    assert df.isna().sum().sum() == 0, "missing values"
    assert set(df["income"]) == {"<=50K", ">50K"}, "bad labels"
    assert df["age"].between(17, 90).all(), "bad age"
print("All checks passed")

# 3. Load: save files and send to MySQL
url = URL.create("mysql+pymysql", username="root",
                 password=getpass("MySQL password: "),
                 host="localhost", database="adult_db")
db = create_engine(url)

for name, df in (("train", train), ("test", test)):
    df.to_csv(OUT / f"{name}.csv", index=False)
    df.to_excel(OUT / f"{name}.xlsx", index=False)
    df.to_sql(name, db, if_exists="replace", index=False)

db.dispose()
print("Done:", len(train), len(test))