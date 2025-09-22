<template>
  <div id="app">
    <h1>Vue 自定义指令聚焦示例</h1>
    <p>页面加载后，下面的输入框会自动获得焦点:</p>
    <input v-focus placeholder="我是自动聚焦的输入框" />
    <p>这个指令是在 main.js 中全局注册的。</p>
  </div>
</template>

<script>
export default {
  name: 'App'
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
input {
  padding: 10px;
  font-size: 16px;
  margin: 10px;
}
</style>