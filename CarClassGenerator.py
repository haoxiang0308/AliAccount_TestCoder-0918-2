import uuid

# Generate a random name for the PHP file
random_name = uuid.uuid4().hex
php_file_name = f"Car_{random_name}.php"

# Define the PHP class content
php_content = '''<?php

class Car {
    private $isRunning = false;

    public function start() {
        if (!$this->isRunning) {
            $this->isRunning = true;
            echo "The car has started.\\n";
        } else {
            echo "The car is already running.\\n";
        }
    }

    public function stop() {
        if ($this->isRunning) {
            $this->isRunning = false;
            echo "The car has stopped.\\n";
        } else {
            echo "The car is already off.\\n";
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
'''

# Write the PHP content to the randomly named file
with open(php_file_name, 'w') as f:
    f.write(php_content)

print(f"PHP file '{php_file_name}' has been created with the Car class.")