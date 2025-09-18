// test_calculator_847293.js - Mocha tests for calculator functions

const { add, subtract } = require('./calculator');
const { expect } = require('chai');

describe('Calculator Functions', function() {
  describe('add()', function() {
    it('should add two positive numbers correctly', function() {
      const result = add(2, 3);
      expect(result).to.equal(5);
    });

    it('should add negative numbers correctly', function() {
      const result = add(-2, -3);
      expect(result).to.equal(-5);
    });

    it('should handle adding zero', function() {
      const result = add(5, 0);
      expect(result).to.equal(5);
    });
  });

  describe('subtract()', function() {
    it('should subtract two positive numbers correctly', function() {
      const result = subtract(5, 3);
      expect(result).to.equal(2);
    });

    it('should handle negative results', function() {
      const result = subtract(3, 5);
      expect(result).to.equal(-2);
    });

    it('should handle subtracting zero', function() {
      const result = subtract(5, 0);
      expect(result).to.equal(5);
    });

    it('should handle subtracting negative numbers', function() {
      const result = subtract(5, -3);
      expect(result).to.equal(8);
    });
  });
});