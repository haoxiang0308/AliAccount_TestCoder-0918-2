<template>
  <div id="app">
    <h1>Filtrando Lista com Propriedade Computada</h1>
    
    <input 
      v-model="filtro" 
      type="text" 
      placeholder="Digite para filtrar..."
      style="padding: 8px; margin: 16px;"
    />
    
    <ul>
      <li v-for="item in itensFiltrados" :key="item.id">
        {{ item.nome }}
      </li>
    </ul>
  </div>
</template>

<script>
export default {
  name: 'App',
  data() {
    return {
      filtro: '',
      itens: [
        { id: 1, nome: 'Maçã' },
        { id: 2, nome: 'Banana' },
        { id: 3, nome: 'Laranja' },
        { id: 4, nome: 'Uva' },
        { id: 5, nome: 'Morango' },
        { id: 6, nome: 'Pera' },
        { id: 7, nome: 'Melancia' }
      ]
    };
  },
  computed: {
    itensFiltrados() {
      if (!this.filtro) {
        return this.itens;
      }
      
      const filtroLower = this.filtro.toLowerCase();
      return this.itens.filter(item => 
        item.nome.toLowerCase().includes(filtroLower)
      );
    }
  }
};
</script>

<style>
#app {
  font-family: Arial, sans-serif;
  max-width: 400px;
  margin: 50px auto;
  padding: 20px;
}

ul {
  list-style: none;
  padding: 0;
}

li {
  background: #f0f0f0;
  margin: 8px 0;
  padding: 12px;
  border-radius: 4px;
}
</style>