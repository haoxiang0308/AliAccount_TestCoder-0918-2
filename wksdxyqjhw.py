
import pandas as pd

# Filtered DataFrame (age > 25)
data = [{'name': 'Bob', 'age': 30, 'city': 'London'}, {'name': 'Charlie', 'age': 35, 'city': 'Paris'}, {'name': 'David', 'age': 28, 'city': 'Tokyo'}]

filtered_df = pd.DataFrame(data)

print("Filtered DataFrame:")
print(filtered_df)
