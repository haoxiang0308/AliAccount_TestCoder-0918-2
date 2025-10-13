const { v4: uuidv4 } = require('uuid');
const fs = require('fs');

const data = {
  users: [
    { id: 1, name: "Alice", email: "alice@example.com" },
    { id: 2, name: "Bob", email: "bob@example.com" },
    { id: 3, name: "Charlie", email: "charlie@example.com" }
  ],
  total: 3,
  success: true
};

const fileName = `/workspace/data_${uuidv4()}.json`;
fs.writeFileSync(fileName, JSON.stringify(data, null, 2));
console.log(`Data saved to ${fileName}`);