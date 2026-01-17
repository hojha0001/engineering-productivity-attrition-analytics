import pandas as pd
from config import DATA_RAW_PATH

def load_raw_data():
    employees = pd.read_csv(f"{DATA_RAW_PATH}/employees.csv")
    activity = pd.read_csv(f"{DATA_RAW_PATH}/engineering_activity.csv")
    signals = pd.read_csv(f"{DATA_RAW_PATH}/people_signals.csv")
    
    return employees, activity, signals
