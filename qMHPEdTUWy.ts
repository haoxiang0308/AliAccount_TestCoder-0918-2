// Класс Product представляет собой модель продукта
class Product {
    id: number;
    name: string;
    price: number;

    constructor(id: number, name: string, price: number) {
        this.id = id;
        this.name = name;
        this.price = price;
    }

    // Метод для получения информации о продукте
    getInfo(): string {
        return `ID: ${this.id}, Название: ${this.name}, Цена: ${this.price}`;
    }
}

// Экспорт класса для использования в других файлах
export default Product;