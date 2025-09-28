// Point.scala
case class Point(x: Double, y: Double)

object Main extends App {
  val point = Point(1.5, 2.7)
  println(s"Created point: $point")

  import java.io.{File, PrintWriter}
  import scala.util.Random

  val fileName = s"/workspace/scala_project/point_data_${Random.nextInt(10000)}.txt"
  val writer = new PrintWriter(new File(fileName))
  writer.write(point.toString)
  writer.close()

  println(s"Point data saved to randomly named file: $fileName")
}
