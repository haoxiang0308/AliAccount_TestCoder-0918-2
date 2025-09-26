<?php

class Car {
    private $brand;
    private $model;
    private $started = false;

    public function __construct($brand, $model) {
        $this->brand = $brand;
        $this->model = $model;
    }

    public function start() {
        if (!$this->started) {
            $this->started = true;
            echo "The {$this->brand} {$this->model} is now running.\n";
        } else {
            echo "The {$this->brand} {$this->model} is already running.\n";
        }
    }

    public function getBrand() {
        return $this->brand;
    }

    public function getModel() {
        return $this->model;
    }

    public function isStarted() {
        return $this->started;
    }
}

?>