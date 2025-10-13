<template>
  <div>
    <h1>Vue Custom Directive Example</h1>
    <input v-focus type="text" placeholder="This input should be focused on mount" />
  </div>
</template>

<script setup>
// Define the custom directive
const vFocus = {
  mounted: (el) => el.focus()
}
</script>

<style scoped>
input {
  padding: 8px;
  font-size: 16px;
  margin-top: 10px;
}
</style>

</script>
</template>