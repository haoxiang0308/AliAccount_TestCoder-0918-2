namespace java com.example.orderservice
namespace py order_service

// Define an Order data structure
struct Order {
  1: i32 id,
  2: string customerName,
  3: string customerEmail,
  4: list<OrderItem> items,
  5: double totalAmount,
  6: string status,
  7: i64 createdAt
}

// Define an OrderItem data structure
struct OrderItem {
  1: i32 productId,
  2: string productName,
  3: i32 quantity,
  4: double price
}

// Define an exception for when an order is not found
exception OrderNotFoundException {
  1: string message
}

// Define the OrderService interface
service OrderService {
  // Create a new order
  i32 createOrder(1: Order order),
  
  // Get an order by ID
  Order getOrder(1: i32 orderId) throws (1: OrderNotFoundException notFound),
  
  // Update an existing order
  bool updateOrder(1: Order order) throws (1: OrderNotFoundException notFound),
  
  // Delete an order by ID
  bool deleteOrder(1: i32 orderId) throws (1: OrderNotFoundException notFound),
  
  // Get all orders for a customer
  list<Order> getOrdersByCustomer(1: string customerEmail),
  
  // Change the status of an order
  bool updateOrderStatus(1: i32 orderId, 2: string newStatus) throws (1: OrderNotFoundException notFound)
}