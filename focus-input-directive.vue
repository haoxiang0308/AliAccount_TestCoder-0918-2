<template>
  <div>
    <h2>Vue Focus Input Directive Example</h2>
    <input v-focus type="text" placeholder="This input will be focused automatically" />
    <br><br>
    <input type="text" placeholder="This input will not be focused" />
  </div>
</template>

<script>
export default {
  name: 'FocusInputDirective',
  directives: {
    // 定义自定义指令 'focus'
    focus: {
      // 当被绑定的元素插入到 DOM 中时...
      mounted(el) {
        // 聚焦元素
        el.focus();
      }
    }
  }
}
</script>

<style scoped>
input {
  padding: 10px;
  margin: 5px;
  border: 2px solid #42b983;
  border-radius: 4px;
}
</style>