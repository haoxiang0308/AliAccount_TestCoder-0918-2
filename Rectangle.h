#ifndef RECTANGLE_H
#define RECTANGLE_H

#include <iostream>

class Rectangle {
private:
    double width;
    double height;

public:
    // Constructor
    Rectangle(double w = 0.0, double h = 0.0) : width(w), height(h) {}

    // Getter methods
    double getWidth() const { return width; }
    double getHeight() const { return height; }

    // Setter methods
    void setWidth(double w) { width = w; }
    void setHeight(double h) { height = h; }

    // Calculate area
    double getArea() const {
        return width * height;
    }

    // Calculate perimeter
    double getPerimeter() const {
        return 2 * (width + height);
    }

    // Display rectangle information
    void display() const {
        std::cout << "Rectangle: width = " << width << ", height = " << height << std::endl;
        std::cout << "Area = " << getArea() << ", Perimeter = " << getPerimeter() << std::endl;
    }
};

#endif // RECTANGLE_H