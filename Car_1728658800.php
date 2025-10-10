<?php

class Car {
    private $make;
    private $model;
    private $year;
    private $isRunning;

    public function __construct($make, $model, $year) {
        $this->make = $make;
        $this->model = $model;
        $this->year = $year;
        $this->isRunning = false;
    }

    public function start() {
        if (!$this->isRunning) {
            $this->isRunning = true;
            echo "The {$this->year} {$this->make} {$this->model} has started.\n";
        } else {
            echo "The car is already running.\n";
        }
    }

    // Optional: A method to stop the car
    public function stop() {
        if ($this->isRunning) {
            $this->isRunning = false;
            echo "The {$this->year} {$this->make} {$this->model} has stopped.\n";
        } else {
            echo "The car is already off.\n";
        }
    }

    // Optional: Get a string representation of the car
    public function __toString() {
        return "{$this->year} {$this->make} {$this->model}";
    }
}

// Example usage:
// $myCar = new Car("Toyota", "Camry", 2020);
// echo $myCar; // Outputs: 2020 Toyota Camry
// $myCar->start(); // Outputs: The 2020 Toyota Camry has started.
// $myCar->start(); // Outputs: The car is already running.
// $myCar->stop(); // Outputs: The 2020 Toyota Camry has stopped.