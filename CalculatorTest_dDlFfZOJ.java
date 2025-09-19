import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.BeforeEach;
import static org.junit.jupiter.api.Assertions.*;

public class CalculatorTest_dDlFfZOJ {
    
    private Calculator calculator;
    
    @BeforeEach
    public void setUp() {
        calculator = new Calculator();
    }
    
    @Test
    public void testAddPositiveNumbers() {
        assertEquals(5, calculator.add(2, 3), "Adding 2 and 3 should equal 5");
    }
    
    @Test
    public void testAddNegativeNumbers() {
        assertEquals(-5, calculator.add(-2, -3), "Adding -2 and -3 should equal -5");
    }
    
    @Test
    public void testAddPositiveAndNegative() {
        assertEquals(1, calculator.add(3, -2), "Adding 3 and -2 should equal 1");
    }
    
    @Test
    public void testAddZero() {
        assertEquals(3, calculator.add(3, 0), "Adding 3 and 0 should equal 3");
        assertEquals(3, calculator.add(0, 3), "Adding 0 and 3 should equal 3");
    }
}