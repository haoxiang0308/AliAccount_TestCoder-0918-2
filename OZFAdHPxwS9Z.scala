object SumListApp extends App {
  def sumList(numbers: List[Int]): Int = {
    numbers.sum
  }

  val exampleList = List(1, 2, 3, 4, 5)
  val result = sumList(exampleList)
  println(s"Sum of $exampleList is $result")
}
