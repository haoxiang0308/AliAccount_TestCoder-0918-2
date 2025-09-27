namespace py order_service

// Определение структуры заказа
struct Order {
  1: i64 id,
  2: string customer_name,
  3: list<OrderItem> items,
  4: string status,
  5: i64 total_amount,
}

// Определение структуры элемента заказа
struct OrderItem {
  1: i64 product_id,
  2: string product_name,
  3: i32 quantity,
  4: i64 unit_price,
}

// Определение исключения
exception OrderNotFoundException {
  1: string message,
}

// Определение сервиса
service OrderService {
  // Метод для создания заказа
  Order createOrder(1: Order order),

  // Метод для получения заказа по ID
  Order getOrder(1: i64 id) throws (1: OrderNotFoundException e),

  // Метод для обновления статуса заказа
  void updateOrderStatus(1: i64 id, 2: string new_status) throws (1: OrderNotFoundException e),
}