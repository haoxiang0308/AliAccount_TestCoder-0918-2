#include <iostream>
#include <utility> // Required for std::swap (though we are implementing our own)

// Template function to swap two variables of any type
template<typename T>
void my_swap(T& a, T& b) {
    T temp = std::move(a); // Use move semantics for efficiency
    a = std::move(b);
    b = temp;
}

int main() {
    int x = 5;
    int y = 10;
    std::cout << "Before swap: x = " << x << ", y = " << y << std::endl;
    my_swap(x, y);
    std::cout << "After swap: x = " << x << ", y = " << y << std::endl;

    double a = 3.14;
    double b = 2.71;
    std::cout << "Before swap: a = " << a << ", b = " << b << std::endl;
    my_swap(a, b);
    std::cout << "After swap: a = " << a << ", b = " << b << std::endl;

    return 0;
}