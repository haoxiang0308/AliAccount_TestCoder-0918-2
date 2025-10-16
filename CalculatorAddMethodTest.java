import org.junit.jupiter.api.Test;
import static org.junit.jupiter.api.Assertions.*;

public class CalculatorAddMethodTest {
    @Test
    public void testAdd() {
        Calculator calculator = new Calculator();
        
        // Test positive numbers
        assertEquals(5, calculator.add(2, 3));
        
        // Test negative numbers
        assertEquals(-1, calculator.add(-2, 1));
        
        // Test zero
        assertEquals(5, calculator.add(5, 0));
        assertEquals(0, calculator.add(0, 0));
        
        // Test large numbers
        assertEquals(1000000, calculator.add(500000, 500000));
    }
}