// 定义一个表示坐标点的样例类
case class Point(x: Double, y: Double)

object PointApp extends App {
  // 创建一个Point实例
  val myPoint = Point(3.5, 7.2)
  println(s"Created point: $myPoint")

  // 生成一个随机文件名
  val randomFileName = s"point_${math.abs(scala.util.Random.nextLong()).toString.take(8)}.txt"
  val filePath = s"/workspace/scala_points/$randomFileName"

  // 将Point实例的信息写入文件
  import java.io.PrintWriter
  val writer = new PrintWriter(filePath)
  try {
    writer.println(myPoint.toString)
  } finally {
    writer.close()
  }

  println(s"Point saved to file: $filePath")
}