// Файл: /workspace/sumFunction.scala

/**
 * Объект, содержащий функцию для суммирования списка чисел.
 */
object SumList {
  /**
   * Суммирует список чисел.
   *
   * @param numbers Список чисел для суммирования.
   * @return Сумма всех чисел в списке.
   */
  def sum(numbers: List[Int]): Int = {
    numbers.foldLeft(0)(_ + _)
  }

  // Пример использования
  def main(args: Array[String]): Unit = {
    val exampleList = List(1, 2, 3, 4, 5)
    println(s"Сумма $exampleList равна ${sum(exampleList)}")
  }
}