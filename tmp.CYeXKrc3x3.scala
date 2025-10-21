// 定义一个Scala样例类表示坐标点
case class Point(x: Double, y: Double) {
  override def toString: String = s"Point($x, $y)"
}

// 示例使用
object PointExample extends App {
  val point1 = Point(3.5, 4.2)
  val point2 = Point(-1.0, 2.7)
  
  println(s"Point 1: $point1")
  println(s"Point 2: $point2")
  
  // 验证样例类的特性
  println(s"Point 1 x coordinate: ${point1.x}")
  println(s"Point 1 y coordinate: ${point1.y}")
  
  // 演示复制功能
  val point3 = point1.copy(y = 10.0)
  println(s"Point 1 copy with new y: $point3")
  
  // 演示相等性比较
  println(s"Point 1 equals Point 2: ${point1 == point2}")
  println(s"Point 1 equals itself: ${point1 == point1.copy()}")
}