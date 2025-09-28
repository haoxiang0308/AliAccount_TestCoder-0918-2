import pandas as pd

# Sample DataFrame
data = {
    'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eva'],
    'Age': [25, 30, 35, 30, 22],
    'City': ['New York', 'London', 'Paris', 'London', 'Tokyo']
}
df = pd.DataFrame(data)

# Filter the DataFrame: Age > 25 and City is London
filtered_df = df[(df['Age'] > 25) & (df['City'] == 'London')]

print("Filtered DataFrame:")
print(filtered_df)

# Optionally, save the filtered DataFrame to a CSV
# filtered_df.to_csv('filtered_output.csv', index=False)
