<?php

class Car {
    private $engineStarted = false;

    public function start() {
        if (!$this->engineStarted) {
            $this->engineStarted = true;
            echo "The car's engine is now running.\n";
        } else {
            echo "The car's engine is already running.\n";
        }
    }
}

// Example usage:
// $myCar = new Car();
// $myCar->start();