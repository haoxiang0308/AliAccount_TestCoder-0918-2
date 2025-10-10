<template>
  <div>
    <h1>Vue 自定义聚焦指令示例</h1>
    <input v-focus type="text" placeholder="这个输入框应该会自动聚焦" />
    <br><br>
    <input type="text" placeholder="这个不会自动聚焦" />
  </div>
</template>

<script>
export default {
  name: 'FocusDirective',
  directives: {
    focus: {
      mounted(el) {
        el.focus();
      }
    }
  }
}
</script>

<style>
input {
  padding: 10px;
  font-size: 16px;
}
</style>