<?php

class Car {
    private $model;
    private $started = false;

    public function __construct($model) {
        $this->model = $model;
    }

    public function start() {
        if (!$this->started) {
            $this->started = true;
            echo "The {$this->model} car is now running.\n";
        } else {
            echo "The {$this->model} car is already running.\n";
        }
    }
}

?>