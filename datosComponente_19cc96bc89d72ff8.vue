<template>
  <div class="data-component">
    <h2>Datos Cargados</h2>
    <div v-if="loading">Cargando...</div>
    <div v-else-if="error">Error: {{ error }}</div>
    <div v-else>
      <ul>
        <li v-for="item in data" :key="item.id">
          {{ item.name }} - {{ item.description }}
        </li>
      </ul>
    </div>
  </div>
</template>

<script>
export default {
  name: 'RandomComponent',
  data() {
    return {
      data: [],
      loading: true,
      error: null
    }
  },
  async created() {
    try {
      // Simulando la carga de datos
      const response = await this.loadData();
      this.data = response;
    } catch (err) {
      this.error = err.message;
    } finally {
      this.loading = false;
    }
  },
  methods: {
    // Método para simular la carga de datos
    async loadData() {
      // En una aplicación real, aquí harías una llamada a una API
      return new Promise(resolve => {
        setTimeout(() => {
          resolve([
            { id: 1, name: 'Elemento 1', description: 'Descripción del elemento 1' },
            { id: 2, name: 'Elemento 2', description: 'Descripción del elemento 2' },
            { id: 3, name: 'Elemento 3', description: 'Descripción del elemento 3' }
          ]);
        }, 1000);
      });
    }
  }
}
</script>

<style scoped>
.data-component {
  padding: 20px;
  border: 1px solid #ccc;
  border-radius: 4px;
}
</style>