import static org.junit.jupiter.api.Assertions.assertEquals;
import org.junit.jupiter.api.Test;

public class TestAddition_8a3b1 {

    // Mock Calculator class for demonstration
    public static class Calculator {
        public int add(int a, int b) {
            return a + b;
        }
    }

    @Test
    public void testAddPositiveNumbers() {
        Calculator calc = new Calculator();
        int result = calc.add(2, 3);
        assertEquals(5, result, "2 + 3 should equal 5");
    }

    @Test
    public void testAddNegativeNumbers() {
        Calculator calc = new Calculator();
        int result = calc.add(-2, -3);
        assertEquals(-5, result, "-2 + (-3) should equal -5");
    }

    @Test
    public void testAddZero() {
        Calculator calc = new Calculator();
        int result = calc.add(5, 0);
        assertEquals(5, result, "5 + 0 should equal 5");
    }

    @Test
    public void testAddPositiveAndNegative() {
        Calculator calc = new Calculator();
        int result = calc.add(10, -3);
        assertEquals(7, result, "10 + (-3) should equal 7");
    }
}