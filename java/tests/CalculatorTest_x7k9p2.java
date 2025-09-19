import static org.junit.Assert.assertEquals;
import org.junit.Test;

public class CalculatorTest_x7k9p2 {
    
    @Test
    public void testAdd() {
        Calculator calc = new Calculator();
        assertEquals(5, calc.add(2, 3));
        assertEquals(0, calc.add(0, 0));
        assertEquals(-1, calc.add(-2, 1));
        assertEquals(100, calc.add(99, 1));
    }
}