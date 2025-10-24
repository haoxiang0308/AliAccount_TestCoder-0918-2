// Define a Scala case class for a coordinate point
case class Coordinate(x: Double, y: Double) {
  override def toString: String = s"Coordinate($x, $y)"
}

object CoordinateApp extends App {
  import java.io.PrintWriter
  import scala.util.Random
  
  // Create an instance of the coordinate
  val point = Coordinate(3.5, 7.2)
  
  // Generate a random filename
  val randomName = "coordinate_" + Random.alphanumeric.take(10).mkString("") + ".txt"
  val fileName = s"/workspace/$randomName"
  
  // Write the coordinate to the randomly named file
  val writer = new PrintWriter(fileName)
  writer.write(point.toString)
  writer.close()
  
  println(s"Coordinate saved to file: $fileName")
  println(s"Content: $point")
}