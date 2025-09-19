<template>
  <div>
    <input v-focus placeholder="I will be focused automatically" />
    <input placeholder="I am a normal input" />
  </div>
</template>

<script>
import vFocus from './directives/v-focus';

export default {
  name: 'App',
  directives: {
    focus: vFocus
  }
}
</script>

<style>
#app {
  font-family: Avenir, Helvetica, Arial, sans-serif;
  -webkit-font-smoothing: antialiased;
  -moz-osx-font-smoothing: grayscale;
  text-align: center;
  color: #2c3e50;
  margin-top: 60px;
}
</style>