import pandas as pd
from pathlib import Path
from database_connection import get_engine


BASE_DIR = Path(__file__).resolve().parent.parent

CSV_PATH = BASE_DIR / "data" / "raw" / "WA_Fn-UseC_-HR-Employee-Attrition.csv"


def load_data():
    df = pd.read_csv(CSV_PATH)

    engine = get_engine()

    df.to_sql(
        name="employees",
        con=engine,
        if_exists="replace",
        index=False
    )

    print("Tabela employees criada com sucesso!")
    print(f"Linhas carregadas: {len(df)}")
    print(f"Colunas carregadas: {len(df.columns)}")


if __name__ == "__main__":
    load_data()