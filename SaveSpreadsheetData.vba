' Sub para salvar dados da planilha em um arquivo com nome aleatório
Sub SaveSpreadsheetDataToFile()
    Dim dados As Variant
    Dim ultimaLinha As Long
    Dim ultimaColuna As Long
    Dim i As Long, j As Long
    Dim conteudo As String
    Dim nomeArquivo As String
    Dim caminho As String
    
    ' Obter as dimensões dos dados
    ultimaLinha = ActiveSheet.Cells(Rows.Count, 1).End(xlUp).Row
    ultimaColuna = ActiveSheet.Cells(1, Columns.Count).End(xlToLeft).Column
    
    ' Carregar dados da planilha para o array
    ReDim dados(1 To ultimaLinha, 1 To ultimaColuna)
    
    For i = 1 To ultimaLinha
        For j = 1 To ultimaColuna
            dados(i, j) = ActiveSheet.Cells(i, j).Value
        Next j
    Next i
    
    ' Criar conteúdo do arquivo a partir do array
    For i = 1 To UBound(dados, 1)
        For j = 1 To UBound(dados, 2)
            conteudo = conteudo & dados(i, j)
            If j < UBound(dados, 2) Then
                conteudo = conteudo & ","  ' Separador de colunas
            End If
        Next j
        conteudo = conteudo & vbCrLf  ' Nova linha após cada linha de dados
    Next i
    
    ' Gerar nome aleatório para o arquivo
    Randomize
    nomeArquivo = "dados_planilha_" & Int(Rnd() * 10000) & ".txt"
    caminho = ThisDocument.Path & "\" & nomeArquivo  ' Salvar no mesmo diretório do documento
    
    ' Escrever conteúdo no arquivo
    Dim fileNum As Integer
    fileNum = FreeFile
    Open caminho For Output As #fileNum
    Print #fileNum, conteudo
    Close #fileNum
    
    MsgBox "Dados salvos com sucesso no arquivo: " & nomeArquivo
End Sub

' Sub para demonstrar o uso do array com dados específicos
Sub DemoArrayUsage()
    ' Supondo que temos dados na planilha ativa
    Dim dados As Variant
    Dim ultimaLinha As Long
    Dim ultimaColuna As Long
    Dim i As Long, j As Long
    
    ' Exemplo de como preencher células para teste
    ActiveSheet.Range("A1:C3").Value = Array(Array("Nome", "Idade", "Cidade"), _
                                             Array("João", 25, "São Paulo"), _
                                             Array("Maria", 30, "Rio de Janeiro"))
    
    ' Obter as dimensões dos dados
    ultimaLinha = ActiveSheet.Cells(Rows.Count, 1).End(xlUp).Row
    ultimaColuna = ActiveSheet.Cells(1, Columns.Count).End(xlToLeft).Column
    
    ' Carregar dados da planilha para o array
    ReDim dados(1 To ultimaLinha, 1 To ultimaColuna)
    
    For i = 1 To ultimaLinha
        For j = 1 To ultimaColuna
            dados(i, j) = ActiveSheet.Cells(i, j).Value
        Next j
    Next i
    
    ' Mostrar conteúdo do array no Immediate Window (Ctrl+G no VBA Editor)
    For i = 1 To UBound(dados, 1)
        For j = 1 To UBound(dados, 2)
            Debug.Print "dados(" & i & "," & j & ") = " & dados(i, j)
        Next j
        Debug.Print "---"
    Next i
    
    ' Chamar a sub para salvar os dados
    Call SaveSpreadsheetDataToFile
End Sub