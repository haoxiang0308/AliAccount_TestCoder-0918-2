/**
 * 订单状态枚举
 */
export enum OrderStatus {
  /** 待付款 */
  PENDING_PAYMENT = 'PENDING_PAYMENT',
  /** 已付款 */
  PAID = 'PAID',
  /** 已发货 */
  SHIPPED = 'SHIPPED',
  /** 已完成 */
  COMPLETED = 'COMPLETED',
  /** 已取消 */
  CANCELLED = 'CANCELLED',
  /** 退款中 */
  REFUNDING = 'REFUNDING',
  /** 已退款 */
  REFUNDED = 'REFUNDED'
}

// 示例用法
console.log('订单状态枚举值:');
console.log(OrderStatus.PENDING_PAYMENT); // 输出: PENDING_PAYMENT
console.log(OrderStatus.PAID);           // 输出: PAID
console.log(OrderStatus.SHIPPED);        // 输出: SHIPPED
console.log(OrderStatus.COMPLETED);      // 输出: COMPLETED
console.log(OrderStatus.CANCELLED);      // 输出: CANCELLED
console.log(OrderStatus.REFUNDING);      // 输出: REFUNDING
console.log(OrderStatus.REFUNDED);       // 输出: REFUNDED