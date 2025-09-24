namespace py orderservice
namespace java orderservice

// Типы ошибок
exception InvalidOrderException {
  1: string message
}

exception OrderNotFoundException {
  1: i64 orderId
}

// Структура заказа
struct Order {
  1: required i64 id,
  2: required string customerId,
  3: required list<OrderItem> items,
  4: required string status,
  5: required string address,
  7: optional string createdAt,
  8: optional string updatedAt
}

// Структура товара в заказе
struct OrderItem {
  1: required i64 productId,
  2: required i32 quantity,
  3: required double price
}

// Сервис обработки заказов
service OrderService {

  // Создать новый заказ
  Order createOrder(1: Order order) throws (1: InvalidOrderException ex),

  // Получить информацию о заказе по ID
  Order getOrder(1: i64 orderId) throws (1: OrderNotFoundException ex),

  // Обновить статус заказа
  void updateOrderStatus(1: i64 orderId, 2: string newStatus) throws (1: OrderNotFoundException ex, 2: InvalidOrderException ex),

  // Отменить заказ
  void cancelOrder(1: i64 orderId) throws (1: OrderNotFoundException ex)
}