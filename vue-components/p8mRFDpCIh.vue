<template>
  <div class="click-counter-component">
    <h2>Click Counter</h2>
    <p>Count: {{ count }}</p>
    <button @click="incrementCounter">Click me!</button>
    <button @click="resetCounter" style="margin-left: 10px;">Reset</button>
  </div>
</template>

<script>
export default {
  name: 'ClickCounter',
  data() {
    return {
      count: 0
    }
  },
  methods: {
    incrementCounter() {
      this.count++
    },
    resetCounter() {
      this.count = 0
    }
  }
}
</script>

<style scoped>
.click-counter-component {
  font-family: Arial, sans-serif;
  text-align: center;
  margin: 20px;
  padding: 20px;
  border: 1px solid #ccc;
  border-radius: 8px;
  max-width: 300px;
}

button {
  padding: 10px 20px;
  font-size: 16px;
  cursor: pointer;
  background-color: #42b983;
  color: white;
  border: none;
  border-radius: 4px;
}

button:hover {
  background-color: #359c6d;
}
</style>