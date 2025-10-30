const nameObject = {
  _name: '',

  getName() {
    return this._name;
  },

  setName(name) {
    if (typeof name === 'string') {
      this._name = name;
    } else {
      throw new Error('Name must be a string');
    }
  }
};

module.exports = nameObject;