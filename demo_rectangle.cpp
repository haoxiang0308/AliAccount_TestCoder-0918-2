#include "Rectangle.h"

int main() {
    // Create a rectangle with width 5 and height 3
    Rectangle rect(5.0, 3.0);
    
    // Display rectangle information
    rect.display();
    
    // Create another rectangle and modify its dimensions
    Rectangle rect2;
    rect2.setWidth(4.5);
    rect2.setHeight(7.2);
    
    std::cout << "\nSecond rectangle:" << std::endl;
    rect2.display();
    
    return 0;
}