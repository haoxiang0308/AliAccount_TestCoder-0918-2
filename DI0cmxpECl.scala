object ListSum {
  def sumList(numbers: List[Int]): Int = {
    numbers.sum
  }
  
  // Alternative implementation using fold
  def sumListFold(numbers: List[Int]): Int = {
    numbers.fold(0)(_ + _)
  }
  
  // Main method for testing
  def main(args: Array[String]): Unit = {
    val testList = List(1, 2, 3, 4, 5)
    println(s"Sum using sum method: ${sumList(testList)}")
    println(s"Sum using fold method: ${sumListFold(testList)}")
  }
}