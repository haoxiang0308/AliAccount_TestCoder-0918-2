const fs = require('fs');
const nameObject = require('./nameObject');

// Generate a random filename
function generateRandomString() {
  const chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789';
  let result = '';
  for (let i = 0; i < 10; i++) {
    result += chars.charAt(Math.floor(Math.random() * chars.length));
  }
  return result;
}

const randomFileName = `/workspace/${generateRandomString()}.js`;
const content = `const nameObject = {
  _name: '',

  getName() {
    return this._name;
  },

  setName(name) {
    this._name = name;
  }
};

module.exports = nameObject;
`;

fs.writeFileSync(randomFileName, content);
console.log(`Object saved to: ${randomFileName}`);