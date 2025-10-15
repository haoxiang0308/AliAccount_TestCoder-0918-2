const { addNumbers } = require('./exampleFunction');

// Using Chai for assertions
const { expect } = require('chai');

describe('addNumbers function', function() {
    it('should add two positive numbers correctly', function() {
        const result = addNumbers(2, 3);
        expect(result).to.equal(5);
    });

    it('should add two negative numbers correctly', function() {
        const result = addNumbers(-2, -3);
        expect(result).to.equal(-5);
    });

    it('should add a positive and negative number correctly', function() {
        const result = addNumbers(5, -3);
        expect(result).to.equal(2);
    });

    it('should handle decimal numbers correctly', function() {
        const result = addNumbers(2.5, 3.7);
        expect(result).to.equal(6.2);
    });

    it('should return 0 when adding zero to zero', function() {
        const result = addNumbers(0, 0);
        expect(result).to.equal(0);
    });
});