// Order Processing Service Definition

namespace java com.example.orderprocessing
namespace py order_processing

// Exception for invalid orders
exception InvalidOrderException {
  1: string message
}

// Order status enumeration
enum OrderStatus {
  PENDING = 1,
  PROCESSING = 2,
  SHIPPED = 3,
  DELIVERED = 4,
  CANCELLED = 5
}

// Order item structure
struct OrderItem {
  1: string productId,
  2: string productName,
  3: i32 quantity,
  4: double price
}

// Order structure
struct Order {
  1: string orderId,
  2: string customerId,
  3: list<OrderItem> items,
  4: double totalAmount,
  5: OrderStatus status,
  6: string shippingAddress
}

// Service for processing orders
service OrderProcessingService {
  // Create a new order
  string createOrder(1: Order order) throws (1: InvalidOrderException ex),
  
  // Get order details by ID
  Order getOrder(1: string orderId) throws (1: InvalidOrderException ex),
  
  // Update order status
  bool updateOrderStatus(1: string orderId, 2: OrderStatus newStatus) throws (1: InvalidOrderException ex),
  
  // Cancel an order
  bool cancelOrder(1: string orderId) throws (1: InvalidOrderException ex),
  
  // Process payment for an order
  bool processPayment(1: string orderId, 2: string paymentMethod) throws (1: InvalidOrderException ex)
}