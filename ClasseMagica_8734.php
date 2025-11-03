<?php

class ClasseMagica
{
    private $propriedades = [];

    // Método mágico para definir propriedades
    public function __set($nome, $valor)
    {
        echo "Definindo propriedade: $nome = $valor\n";
        $this->propriedades[$nome] = $valor;
    }

    // Método mágico para obter propriedades
    public function __get($nome)
    {
        echo "Acessando propriedade: $nome\n";
        if (array_key_exists($nome, $this->propriedades)) {
            return $this->propriedades[$nome];
        }
        return null;
    }

    // Método mágico para verificar se uma propriedade existe
    public function __isset($nome)
    {
        echo "Verificando se a propriedade '$nome' está definida\n";
        return isset($this->propriedades[$nome]);
    }

    // Método mágico para apagar uma propriedade
    public function __unset($nome)
    {
        echo "Apagando propriedade: $nome\n";
        unset($this->propriedades[$nome]);
    }

    // Método mágico chamado quando o objeto é chamado como uma função
    public function __invoke($parametro = null)
    {
        echo "O objeto foi chamado como uma função";
        if ($parametro) {
            echo " com parâmetro: $parametro";
        }
        echo "\n";
        return "Resultado da invocação";
    }

    // Método mágico para converter o objeto para string
    public function __toString()
    {
        return "Este é um objeto da classe ClasseMagica com " . count($this->propriedades) . " propriedades.";
    }

    // Método mágico chamado quando o objeto é clonado
    public function __clone()
    {
        echo "Clonando o objeto...\n";
        $this->propriedades = $this->propriedades; // Cópia rasa
    }

    // Método mágico chamado antes da serialização
    public function __sleep()
    {
        echo "Preparando para serializar o objeto...\n";
        return array_keys($this->propriedades);
    }

    // Método mágico chamado após a desserialização
    public function __wakeup()
    {
        echo "Restaurando o objeto após desserialização...\n";
        if (!isset($this->propriedades)) {
            $this->propriedades = [];
        }
    }

    // Método mágico para chamar métodos inexistentes
    public function __call($nome, $argumentos)
    {
        echo "Tentando chamar o método '$nome' com argumentos: " . implode(", ", $argumentos) . "\n";
        return "Método dinâmico executado";
    }

    // Método mágico estático para chamar métodos estáticos inexistentes
    public static function __callStatic($nome, $argumentos)
    {
        echo "Tentando chamar o método estático '$nome' com argumentos: " . implode(", ", $argumentos) . "\n";
        return "Método estático dinâmico executado";
    }
}

// Exemplo de uso
$objeto = new ClasseMagica();

// Testando __set e __get
$objeto->nome = "Exemplo";
echo $objeto->nome . "\n";

// Testando __isset
var_dump(isset($objeto->nome));

// Testando __unset
unset($objeto->nome);
var_dump(isset($objeto->nome));

// Testando __toString
echo $objeto . "\n";

// Testando __invoke
$resultado = $objeto("parâmetro de teste");
echo $resultado . "\n";

// Testando __call
$objeto->metodoInexistente("arg1", "arg2");

// Testando __callStatic
ClasseMagica::metodoEstaticoInexistente("arg1", "arg2");

// Testando __clone
$objeto2 = clone $objeto;

// Testando __sleep e __wakeup
$serializado = serialize($objeto);
$novoObjeto = unserialize($serializado);