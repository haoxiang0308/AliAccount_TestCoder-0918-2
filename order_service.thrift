namespace py orderservice
namespace java orderservice

// Определение типа Order
struct Order {
    1: i64 id,
    2: string customer_name,
    3: string product,
    4: i32 quantity,
    5: double price,
    6: string status = "pending"
}

// Определение исключения для ошибок
exception OrderNotFoundException {
    1: string message
}

// Определение сервиса
service OrderService {
    // Создать новый заказ
    Order createOrder(1: string customer_name, 2: string product, 3: i32 quantity, 4: double price)
        throws (1: OrderNotFoundException e),

    // Получить заказ по ID
    Order getOrder(1: i64 id)
        throws (1: OrderNotFoundException e),

    // Обновить статус заказа
    void updateOrderStatus(1: i64 id, 2: string status)
        throws (1: OrderNotFoundException e),

    // Удалить заказ по ID
    void deleteOrder(1: i64 id)
        throws (1: OrderNotFoundException e)
}