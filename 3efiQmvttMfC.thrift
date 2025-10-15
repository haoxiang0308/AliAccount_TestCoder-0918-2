namespace java com.example.order
namespace py order_service

// Define an order item
struct OrderItem {
  1: i32 productId,
  2: string productName,
  3: i32 quantity,
  4: double price
}

// Define an order
struct Order {
  1: i64 orderId,
  2: string customerEmail,
  3: list<OrderItem> items,
  4: double totalAmount,
  5: string status,
  6: i64 createdAt
}

// Define exceptions
exception OrderNotFoundException {
  1: string message
}

exception InvalidOrderException {
  1: string message
}

// Define the service
service OrderService {
  // Create a new order
  i64 createOrder(1: Order order) throws (1: InvalidOrderException e),
  
  // Get order by ID
  Order getOrder(1: i64 orderId) throws (1: OrderNotFoundException e),
  
  // Update order status
  void updateOrderStatus(1: i64 orderId, 2: string status) throws (1: OrderNotFoundException e),
  
  // List all orders for a customer
  list<Order> getOrdersByCustomer(1: string customerEmail),
  
  // Cancel an order
  void cancelOrder(1: i64 orderId) throws (1: OrderNotFoundException e)
}