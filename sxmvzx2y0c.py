# Filtered DataFrame
# Criteria: Age > 21

import pandas as pd

data = {'Name': {0: 'Alice', 1: 'Bob', 3: 'David', 4: 'Eva'}, 'Age': {0: 25, 1: 32, 3: 47, 4: 22}, 'City': {0: 'New York', 1: 'London', 3: 'Tokyo', 4: 'Berlin'}}

filtered_df = pd.DataFrame(data)

print("Filtered DataFrame:")
print(filtered_df)
