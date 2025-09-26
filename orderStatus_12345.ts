/**
 * 枚举表示订单的不同状态
 */
export enum OrderStatus {
  /**
   * 订单已创建，待支付
   */
  PENDING = 'pending',

  /**
   * 订单已支付，待发货
   */
  PAID = 'paid',

  /**
   * 订单已发货
   */
  SHIPPED = 'shipped',

  /**
   * 订单已完成
   */
  DELIVERED = 'delivered',

  /**
   * 订单已取消
   */
  CANCELLED = 'cancelled',
}
