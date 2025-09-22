object SumList {
  def sumNumbers(numbers: List[Double]): Double = {
    numbers.sum
  }

  def main(args: Array[String]): Unit = {
    val exampleList = List(1.0, 2.5, 3.7, 4.2)
    val result = sumNumbers(exampleList)
    println(s"The sum of $exampleList is $result")
  }
}