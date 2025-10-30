// Componente Vue com propriedade computada para filtrar lista
// e salvar em arquivo com nome aleatório

// Exemplo de componente Vue 3 Composition API
import { ref, computed } from 'vue'

export default {
  setup() {
    // Dados reativos
    const lista = ref([
      { id: 1, nome: 'Produto A', categoria: 'eletronicos', preco: 100 },
      { id: 2, nome: 'Produto B', categoria: 'livros', preco: 50 },
      { id: 3, nome: 'Produto C', categoria: 'eletronicos', preco: 200 },
      { id: 4, nome: 'Produto D', categoria: 'roupas', preco: 80 },
      { id: 5, nome: 'Produto E', categoria: 'livros', preco: 30 }
    ])
    
    // Filtro ativo
    const filtroCategoria = ref('eletronicos')
    
    // Propriedade computada para filtrar a lista
    const listaFiltrada = computed(() => {
      return lista.value.filter(item => item.categoria === filtroCategoria.value)
    })
    
    // Função para gerar nome de arquivo aleatório
    const gerarNomeArquivo = () => {
      const caracteres = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789'
      let nome = 'filtro_lista_'
      for (let i = 0; i < 10; i++) {
        nome += caracteres.charAt(Math.floor(Math.random() * caracteres.length))
      }
      nome += '.json'
      return nome
    }
    
    // Função para salvar a lista filtrada em arquivo
    const salvarListaFiltrada = () => {
      const nomeArquivo = gerarNomeArquivo()
      
      // Converter dados para JSON
      const dados = JSON.stringify(listaFiltrada.value, null, 2)
      
      // Criar blob e elemento de link para download
      const blob = new Blob([dados], { type: 'application/json' })
      const url = URL.createObjectURL(blob)
      const link = document.createElement('a')
      link.href = url
      link.download = nomeArquivo
      
      // Simular clique para download
      document.body.appendChild(link)
      link.click()
      document.body.removeChild(link)
      
      // Liberar o objeto URL
      URL.revokeObjectURL(url)
      
      console.log(`Lista filtrada salva no arquivo: ${nomeArquivo}`)
    }
    
    return {
      lista,
      filtroCategoria,
      listaFiltrada,
      salvarListaFiltrada
    }
  }
}