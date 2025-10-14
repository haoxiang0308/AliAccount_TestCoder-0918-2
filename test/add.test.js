const assert = require('assert');
const add = require('../add');

describe('Add Function', function() {
  it('should add two positive numbers', function() {
    assert.strictEqual(add(2, 3), 5);
  });

  it('should add a positive and a negative number', function() {
    assert.strictEqual(add(5, -2), 3);
  });

  it('should add two negative numbers', function() {
    assert.strictEqual(add(-1, -1), -2);
  });
});