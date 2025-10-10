object SumFunction {
  def sumList(numbers: List[Int]): Int = {
    numbers.sum
  }

  // Пример использования
  def main(args: Array[String]): Unit = {
    val numbers = List(1, 2, 3, 4, 5)
    println(s"Сумма списка $numbers равна ${sumList(numbers)}")
  }
}