const { addNumbers } = require('./source_function');
const assert = require('assert');

describe('addNumbers', function() {
  it('should correctly add two positive numbers', function() {
    assert.strictEqual(addNumbers(2, 3), 5);
  });

  it('should correctly add two negative numbers', function() {
    assert.strictEqual(addNumbers(-2, -3), -5);
  });

  it('should correctly add a positive and a negative number', function() {
    assert.strictEqual(addNumbers(5, -3), 2);
  });

  it('should throw an error if the first argument is not a number', function() {
    assert.throws(() => addNumbers('2', 3), Error);
  });

  it('should throw an error if the second argument is not a number', function() {
    assert.throws(() => addNumbers(2, '3'), Error);
  });
});