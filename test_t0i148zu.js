const { expect } = require('chai');
const { add, multiply, isEven } = require('./calculate');

describe('Calculate Functions Test Suite', function() {
    describe('add function', function() {
        it('should return the sum of two positive numbers', function() {
            const result = add(2, 3);
            expect(result).to.equal(5);
        });

        it('should return the sum of two negative numbers', function() {
            const result = add(-2, -3);
            expect(result).to.equal(-5);
        });

        it('should return the sum of a positive and negative number', function() {
            const result = add(5, -3);
            expect(result).to.equal(2);
        });

        it('should return the sum when one number is zero', function() {
            const result = add(0, 5);
            expect(result).to.equal(5);
        });
    });

    describe('multiply function', function() {
        it('should return the product of two positive numbers', function() {
            const result = multiply(3, 4);
            expect(result).to.equal(12);
        });

        it('should return zero when multiplying by zero', function() {
            const result = multiply(5, 0);
            expect(result).to.equal(0);
        });

        it('should return a negative number when one operand is negative', function() {
            const result = multiply(-3, 4);
            expect(result).to.equal(-12);
        });

        it('should return a positive number when both operands are negative', function() {
            const result = multiply(-3, -4);
            expect(result).to.equal(12);
        });
    });

    describe('isEven function', function() {
        it('should return true for even numbers', function() {
            const result = isEven(4);
            expect(result).to.be.true;
        });

        it('should return false for odd numbers', function() {
            const result = isEven(5);
            expect(result).to.be.false;
        });

        it('should return true for zero', function() {
            const result = isEven(0);
            expect(result).to.be.true;
        });

        it('should return false for negative odd numbers', function() {
            const result = isEven(-3);
            expect(result).to.be.false;
        });

        it('should return true for negative even numbers', function() {
            const result = isEven(-4);
            expect(result).to.be.true;
        });
    });
});