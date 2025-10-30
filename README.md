# Armazenamento de Dados de Planilha em Array VBA

Este projeto contém um script VBA que demonstra como:

1. Carregar dados de uma planilha Excel para um array (matriz) VBA
2. Salvar esses dados em um arquivo com nome aleatório

## Conteúdo do Script

O arquivo `SaveSpreadsheetData.vba` contém duas sub-rotinas principais:

### `SaveSpreadsheetDataToFile()`
- Lê os dados da planilha ativa
- Armazena os dados em um array bidimensional
- Gera um nome aleatório para o arquivo de saída
- Salva os dados em formato CSV (valores separados por vírgula)

### `DemoArrayUsage()`
- Preenche células de exemplo na planilha com dados de teste
- Demonstra como carregar esses dados em um array
- Exibe os valores do array na janela Immediate (Ctrl+G no editor VBA)
- Chama a função de salvamento

## Como Usar

1. Abra o Excel e pressione `Alt + F11` para acessar o Editor VBA
2. Insira um novo módulo (`Inserir > Módulo`)
3. Cole o conteúdo do arquivo `SaveSpreadsheetData.vba` no módulo
4. Execute a sub-rotina `DemoArrayUsage` para testar a funcionalidade

## Recursos Demonstrados

- Declaração e uso de arrays bidimensionais em VBA
- Detecção automática de dimensões da planilha
- Manipulação de strings para formatação de dados
- Geração de nomes de arquivos aleatórios
- Leitura e escrita de arquivos de texto
- Uso de loops para percorrer células da planilha