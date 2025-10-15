import static org.junit.jupiter.api.Assertions.assertEquals;
import org.junit.jupiter.api.Test;

public class TestCalculatorAdd_5823 {
    
    @Test
    public void testAddPositiveNumbers() {
        Calculator calculator = new Calculator();
        int result = calculator.add(5, 3);
        assertEquals(8, result, "5 + 3 should equal 8");
    }
    
    @Test
    public void testAddNegativeNumbers() {
        Calculator calculator = new Calculator();
        int result = calculator.add(-5, -3);
        assertEquals(-8, result, "-5 + (-3) should equal -8");
    }
    
    @Test
    public void testAddZero() {
        Calculator calculator = new Calculator();
        int result = calculator.add(0, 5);
        assertEquals(5, result, "0 + 5 should equal 5");
    }
    
    @Test
    public void testAddWithZero() {
        Calculator calculator = new Calculator();
        int result = calculator.add(7, 0);
        assertEquals(7, result, "7 + 0 should equal 7");
    }
    
    @Test
    public void testAddNegativeAndPositive() {
        Calculator calculator = new Calculator();
        int result = calculator.add(-5, 10);
        assertEquals(5, result, "-5 + 10 should equal 5");
    }
}

class Calculator {
    public int add(int a, int b) {
        return a + b;
    }
}