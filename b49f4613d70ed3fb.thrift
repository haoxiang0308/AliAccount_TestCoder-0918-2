namespace java com.example.orderservice
namespace py order_service
namespace cpp order_service

// Определение структуры заказа
struct Order {
  1: i64 id,
  2: string customerName,
  3: string customerEmail,
  4: list<OrderItem> items,
  5: double totalAmount,
  6: string status,
  7: i64 createdAt,
  8: i64 updatedAt
}

// Определение элемента заказа
struct OrderItem {
  1: i64 productId,
  2: string productName,
  3: i32 quantity,
  4: double price
}

// Определение исключения
exception OrderException {
  1: string message
}

// Определение сервиса
service OrderService {
  // Создание нового заказа
  Order createOrder(1: Order order) throws (1: OrderException ex),
  
  // Получение заказа по ID
  Order getOrderById(1: i64 orderId) throws (1: OrderException ex),
  
  // Обновление статуса заказа
  bool updateOrderStatus(1: i64 orderId, 2: string status) throws (1: OrderException ex),
  
  // Получение всех заказов клиента
  list<Order> getOrdersByCustomer(1: string customerEmail) throws (1: OrderException ex),
  
  // Получение всех заказов
  list<Order> getAllOrders() throws (1: OrderException ex),
  
  // Удаление заказа
  bool deleteOrder(1: i64 orderId) throws (1: OrderException ex)
}