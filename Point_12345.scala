// 定义一个表示坐标点的样例类
case class Point(x: Double, y: Double)

// 定义一个包含 main 方法的对象用于运行示例
object PointApp {
  def main(args: Array[String]): Unit = {
    // 示例：创建一个 Point 实例
    val myPoint = Point(3.5, 7.2)
    println(s"创建的点是: $myPoint")
  }
}