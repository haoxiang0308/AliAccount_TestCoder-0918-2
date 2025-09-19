
import pandas as pd

# Recreate the filtered DataFrame
data = {
    'name': ['Alice', 'Bob', 'David', 'Eve'],
    'age': [25, 32, 47, 22],
    'city': ['New York', 'London', 'Tokyo', 'Berlin']
}
filtered_df = pd.DataFrame(data)

print("Recreated filtered DataFrame:")
print(filtered_df)
