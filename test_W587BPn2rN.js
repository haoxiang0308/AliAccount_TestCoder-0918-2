// test_W587BPn2rN.js - Mocha tests for calculator functions

const { add, subtract, multiply, divide } = require('./calculator');
const assert = require('assert');

describe('Calculator Tests', function() {
  describe('add()', function() {
    it('should add two positive numbers correctly', function() {
      const result = add(5, 3);
      assert.strictEqual(result, 8);
    });

    it('should add negative numbers correctly', function() {
      const result = add(-5, -3);
      assert.strictEqual(result, -8);
    });

    it('should handle adding zero', function() {
      const result = add(5, 0);
      assert.strictEqual(result, 5);
    });
  });

  describe('subtract()', function() {
    it('should subtract two positive numbers correctly', function() {
      const result = subtract(5, 3);
      assert.strictEqual(result, 2);
    });

    it('should handle negative results', function() {
      const result = subtract(3, 5);
      assert.strictEqual(result, -2);
    });
  });

  describe('multiply()', function() {
    it('should multiply two positive numbers correctly', function() {
      const result = multiply(5, 3);
      assert.strictEqual(result, 15);
    });

    it('should handle multiplication by zero', function() {
      const result = multiply(5, 0);
      assert.strictEqual(result, 0);
    });

    it('should handle negative numbers', function() {
      const result = multiply(-5, 3);
      assert.strictEqual(result, -15);
    });
  });

  describe('divide()', function() {
    it('should divide two positive numbers correctly', function() {
      const result = divide(6, 3);
      assert.strictEqual(result, 2);
    });

    it('should handle decimal results', function() {
      const result = divide(5, 2);
      assert.strictEqual(result, 2.5);
    });

    it('should throw an error when dividing by zero', function() {
      assert.throws(() => divide(5, 0), {
        name: 'Error',
        message: 'Division by zero is not allowed'
      });
    });
  });
});