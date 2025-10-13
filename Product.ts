/**
 * Интерфейс, описывающий продукт.
 */
interface Product {
  /**
   * Уникальный идентификатор продукта.
   */
  id: number;

  /**
   * Название продукта.
   */
  название: string;

  /**
   * Цена продукта.
   */
  цена: number;
}

// Пример использования
const exampleProduct: Product = {
  id: 1,
  название: "Ноутбук",
  цена: 999.99
};

console.log(exampleProduct);