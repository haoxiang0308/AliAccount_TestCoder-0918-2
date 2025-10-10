namespace py order_service

// Типы данных
struct OrderItem {
  1: i32 product_id,
  2: i32 quantity,
  3: double price,
}

struct Order {
  1: i32 order_id,
  2: list<OrderItem> items,
  3: string customer_name,
  4: string customer_email,
  5: string status = "PENDING", // Статус по умолчанию
  6: double total_amount,
}

exception OrderNotFoundException {
  1: string message,
}

exception InvalidOrderException {
  1: string message,
}

// Сервис
service OrderService {
  // Создать новый заказ
  i32 createOrder(1: Order order) throws (1: InvalidOrderException ex),

  // Получить заказ по ID
  Order getOrder(1: i32 order_id) throws (1: OrderNotFoundException ex),

  // Обновить статус заказа
  void updateOrderStatus(1: i32 order_id, 2: string new_status) throws (1: OrderNotFoundException ex),

  // Рассчитать общую сумму заказа
  double calculateTotal(1: Order order),
}