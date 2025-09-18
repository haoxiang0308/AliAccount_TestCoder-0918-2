object SumList {
  def sumList(numbers: List[Double]): Double = {
    numbers.sum
  }
  
  // Alternative implementation using fold
  def sumListFold(numbers: List[Double]): Double = {
    numbers.fold(0.0)(_ + _)
  }
  
  // Main method for testing
  def main(args: Array[String]): Unit = {
    val testList = List(1.0, 2.5, 3.7, 4.2, 5.1)
    println(s"Sum using sum method: ${sumList(testList)}")
    println(s"Sum using fold method: ${sumListFold(testList)}")
  }
}