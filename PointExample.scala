// 定义一个表示坐标点的样例类
case class Point(x: Double, y: Double)

object PointExample extends App {
  // 创建一个 Point 实例
  val myPoint = Point(3.5, 7.2)
  println(s"创建的点是: $myPoint")

  // 保存到文件的逻辑将在 Scala 代码之外由 shell 完成
  // 此处仅定义类和一个实例用于演示
}