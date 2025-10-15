<template>
  <div>
    <button @click="increment">Count is: {{ count }}</button>
  </div>
</template>

<script>
export default {
  name: 'CounterButton',
  data() {
    return {
      count: 0
    }
  },
  methods: {
    increment() {
      this.count++
    }
  }
}
</script>

<style scoped>
button {
  font-size: 2em;
  padding: 0.5em 1em;
  cursor: pointer;
}
</style>