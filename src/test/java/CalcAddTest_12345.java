import static org.junit.jupiter.api.Assertions.assertEquals;
import org.junit.jupiter.api.Test;

public class CalcAddTest_12345 {

    @Test
    public void testAdd_PositiveNumbers() {
        Calculator calc = new Calculator();
        int result = calc.add(2, 3);
        assertEquals(5, result, "2 + 3 should equal 5");
    }

    @Test
    public void testAdd_Zero() {
        Calculator calc = new Calculator();
        int result = calc.add(0, 0);
        assertEquals(0, result, "0 + 0 should equal 0");
    }

    @Test
    public void testAdd_NegativeNumbers() {
        Calculator calc = new Calculator();
        int result = calc.add(-1, -1);
        assertEquals(-2, result, "-1 + -1 should equal -2");
    }

    @Test
    public void testAdd_MixedSign() {
        Calculator calc = new Calculator();
        int result = calc.add(-5, 10);
        assertEquals(5, result, "-5 + 10 should equal 5");
    }
}