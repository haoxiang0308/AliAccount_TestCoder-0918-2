/**
 * 枚举：订单状态
 */
export enum OrderStatus {
  Pending = 'pending',      // 待支付
  Paid = 'paid',            // 已支付
  Shipped = 'shipped',      // 已发货
  Delivered = 'delivered',  // 已送达
  Cancelled = 'cancelled',  // 已取消
  Refunded = 'refunded',    // 已退款
}