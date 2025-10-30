// Enum com casos associados em Swift
enum Resultado<T> {
    case sucesso(T)
    case falha(String)
    case carregando(Progresso?)
}

// Struct auxiliar para demonstração
struct Progresso {
    let valor: Double
    let mensagem: String
}

// Exemplo de uso
let resultado1 = Resultado.sucesso("Operação concluída com sucesso!")
let resultado2 = Resultado.falha("Erro de conexão")
let resultado3 = Resultado.carregando(Progresso(valor: 0.5, mensagem: "Processando..."))

// Função para demonstrar pattern matching
func descreverResultado<T>(_ resultado: Resultado<T>) -> String {
    switch resultado {
    case .sucesso(let valor):
        return "Sucesso: \(valor)"
    case .falha(let mensagem):
        return "Falha: \(mensagem)"
    case .carregando(let progresso?):
        return "Carregando: \(progresso.mensagem) (\(Int(progresso.valor * 100))%)"
    case .carregando(nil):
        return "Carregando..."
    }
}

// Testando a função
print(descreverResultado(resultado1))
print(descreverResultado(resultado2))
print(descreverResultado(resultado3))