const { expect } = require('chai');
const { add } = require('../src/utils');

describe('Utils', function() {
  describe('add', function() {
    it('should add two numbers correctly', function() {
      const result = add(1, 2);
      expect(result).to.equal(3);
    });

    it('should handle negative numbers', function() {
      const result = add(-1, -2);
      expect(result).to.equal(-3);
    });

    it('should handle decimals', function() {
      const result = add(0.1, 0.2);
      // Using closeTo for floating point comparison
      expect(result).to.be.closeTo(0.3, 0.001);
    });
  });
});