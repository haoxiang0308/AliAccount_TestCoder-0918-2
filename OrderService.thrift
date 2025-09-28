namespace java com.example.service

// Определение структуры заказа
struct Order {
  1: i64 id,
  2: string description,
  3: double total_amount,
  4: string status
}

// Определение сервиса для обработки заказов
service OrderService {
  // Метод для получения заказа по ID
  Order getOrder(1: i64 orderId),

  // Метод для сохранения нового заказа
  void saveOrder(1: Order order)
}