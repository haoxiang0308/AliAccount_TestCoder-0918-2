namespace py order_service

// Типы данных
struct Order {
  1: i64 id,
  2: string customer_name,
  3: list<OrderItem> items,
  4: double total_amount,
  5: string status,
  6: i64 timestamp
}

struct OrderItem {
  1: i64 product_id,
  2: string product_name,
  3: i32 quantity,
  4: double price
}

struct PlaceOrderRequest {
  1: string customer_name,
  2: list<OrderItem> items
}

struct PlaceOrderResponse {
  1: i64 order_id,
  2: string status,
  3: string message
}

exception OrderException {
  1: string message
}

// Сервис
service OrderService {
  PlaceOrderResponse place_order(1: PlaceOrderRequest request) throws (1: OrderException ex),
  Order get_order(1: i64 order_id) throws (1: OrderException ex)
}