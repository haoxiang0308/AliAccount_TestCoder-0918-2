<template>
  <div>
    <input type="text" v-focus placeholder="This input should be focused on mount" />
    <p>Try clicking away and then refreshing the page to see the focus effect.</p>
  </div>
</template>

<script setup>
// Define the custom directive
const vFocus = {
  mounted: (el) => {
    el.focus();
  }
}
</script>

<style scoped>
input {
  padding: 8px;
  margin: 10px;
  border: 1px solid #ccc;
  border-radius: 4px;
}
</style>