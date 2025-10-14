<?php

class Car {
    private $isRunning = false;

    public function start() {
        if (!$this->isRunning) {
            $this->isRunning = true;
            echo "The car has started.\n";
        } else {
            echo "The car is already running.\n";
        }
    }

    public function stop() {
        if ($this->isRunning) {
            $this->isRunning = false;
            echo "The car has stopped.\n";
        } else {
            echo "The car is already off.\n";
        }
    }

    public function isRunning() {
        return $this->isRunning;
    }
}

// Example usage:
// \$myCar = new Car();
// \$myCar->start();
// echo \$myCar->isRunning() ? 'Running' : 'Not Running';
