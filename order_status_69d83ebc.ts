/**
 * 订单状态枚举
 */
export enum OrderStatus {
  /** 待支付 */
  PendingPayment = 'PENDING_PAYMENT',
  
  /** 已支付 */
  Paid = 'PAID',
  
  /** 处理中 */
  Processing = 'PROCESSING',
  
  /** 已发货 */
  Shipped = 'SHIPPED',
  
  /** 已完成 */
  Completed = 'COMPLETED',
  
  /** 已取消 */
  Cancelled = 'CANCELLED',
  
  /** 已退款 */
  Refunded = 'REFUNDED'
}
