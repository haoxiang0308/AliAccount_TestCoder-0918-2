// 定义订单状态枚举
enum OrderStatus {
  Pending = "Pending", // 待处理
  Confirmed = "Confirmed", // 已确认
  Processing = "Processing", // 处理中
  Shipped = "Shipped", // 已发货
  Delivered = "Delivered", // 已送达
  Cancelled = "Cancelled", // 已取消
  Returned = "Returned", // 已退货
  Refunded = "Refunded" // 已退款
}

export default OrderStatus;