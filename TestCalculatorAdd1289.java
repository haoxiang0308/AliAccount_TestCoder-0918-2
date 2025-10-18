import org.junit.jupiter.api.Test;
import static org.junit.jupiter.api.Assertions.assertEquals;

public class TestCalculatorAdd1289 {
    
    // Calculator class to be tested
    public static class Calculator {
        public int add(int a, int b) {
            return a + b;
        }
        
        public double add(double a, double b) {
            return a + b;
        }
    }
    
    @Test
    public void testAddPositiveIntegers() {
        Calculator calculator = new Calculator();
        int result = calculator.add(2, 3);
        assertEquals(5, result, "2 + 3 should equal 5");
    }
    
    @Test
    public void testAddNegativeIntegers() {
        Calculator calculator = new Calculator();
        int result = calculator.add(-2, -3);
        assertEquals(-5, result, "(-2) + (-3) should equal -5");
    }
    
    @Test
    public void testAddPositiveAndNegativeInteger() {
        Calculator calculator = new Calculator();
        int result = calculator.add(10, -5);
        assertEquals(5, result, "10 + (-5) should equal 5");
    }
    
    @Test
    public void testAddWithZero() {
        Calculator calculator = new Calculator();
        int result = calculator.add(7, 0);
        assertEquals(7, result, "7 + 0 should equal 7");
    }
    
    @Test
    public void testAddFloatingPointNumbers() {
        Calculator calculator = new Calculator();
        double result = calculator.add(2.5, 3.7);
        assertEquals(6.2, result, 0.01, "2.5 + 3.7 should equal 6.2 (within 0.01 tolerance)");
    }
}