namespace py order_service
namespace java com.example.orderservice

// Определение типа данных для элемента заказа
struct OrderItem {
    1: required i64 productId,
    2: required string name,
    3: required i32 quantity,
    4: required double price
}

// Определение типа данных для адреса
struct Address {
    1: required string street,
    2: required string city,
    3: required string zipCode
}

// Определение типа данных для заказа
struct Order {
    1: required i64 orderId,
    2: required list<OrderItem> items,
    3: required Address shippingAddress,
    4: required double totalAmount,
    5: optional string status = "PENDING"
}

// Определение исключения для несуществующего заказа
exception OrderNotFoundException {
    1: string message
}

// Определение сервиса
service OrderService {
    // Создать новый заказ
    Order createOrder(1: Order order),

    // Получить заказ по ID
    Order getOrder(1: i64 orderId) throws (1: OrderNotFoundException notFound),

    // Обновить статус заказа
    void updateOrderStatus(1: i64 orderId, 2: string status) throws (1: OrderNotFoundException notFound),

    // Получить все заказы
    list<Order> getAllOrders()
}