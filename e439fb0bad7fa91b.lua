-- Criando uma tabela Lua com métodos e usando metatable
local minha_tabela = {}
minha_tabela.valor = 0

-- Definindo métodos para a tabela
function minha_tabela:soma(valor)
    self.valor = self.valor + valor
    return self
end

function minha_tabela:multiplica(valor)
    self.valor = self.valor * valor
    return self
end

function minha_tabela:imprime()
    print("Valor atual: " .. self.valor)
    return self
end

-- Criando metatable com __index para permitir encadeamento de métodos
local metatable = {}
metatable.__index = minha_tabela

-- Adicionando metamétodo __tostring para representação em string
function metatable.__tostring(self)
    return "Tabela com valor: " .. tostring(self.valor)
end

-- Aplicando a metatable à tabela
setmetatable(minha_tabela, metatable)

-- Exemplo de uso
print("Exemplo de uso da tabela com métodos:")
local obj = {}
setmetatable(obj, metatable)
obj:soma(5):multiplica(2):imprime()
print(tostring(obj))

-- Retornando a tabela para ser utilizável quando o arquivo for carregado
return minha_tabela