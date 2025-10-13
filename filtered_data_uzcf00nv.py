# This file was generated automatically.
# Filtered DataFrame based on Age > 25.

import pandas as pd

data = [{'Name': 'Bob', 'Age': 30, 'City': 'London'}, {'Name': 'Charlie', 'Age': 35, 'City': 'Paris'}, {'Name': 'David', 'Age': 30, 'City': 'New York'}]
df_filtered = pd.DataFrame(data)

print("Filtered DataFrame:")
print(df_filtered)
