<template>
  <div>
    <h1>Component Data</h1>
    <div v-if="loading">Loading...</div>
    <div v-else-if="error">Error: {{ error }}</div>
    <div v-else>
      <ul>
        <li v-for="item in data" :key="item.id">{{ item.name }}</li>
      </ul>
    </div>
  </div>
</template>

<script>
export default {
  name: 'MyComponent',
  data() {
    return {
      data: [],
      loading: true,
      error: null
    }
  },
  async created() {
    try {
      // Simulate API call
      const response = await fetch('https://jsonplaceholder.typicode.com/users');
      this.data = await response.json();
    } catch (err) {
      this.error = err.message;
    } finally {
      this.loading = false;
    }
  }
}
</script>

<style scoped>
h1 {
  color: #333;
}
</style>