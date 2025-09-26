// Определение интерфейса Product
interface Product {
  id: number;
  название: string;
  цена: number;
}

// Пример использования
const товар: Product = {
  id: 1,
  название: "Пример товара",
  цена: 99.99
};

console.log(товар);