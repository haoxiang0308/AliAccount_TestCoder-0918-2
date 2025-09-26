<template>
  <div>
    <h1>Vue 自定义聚焦指令示例</h1>
    <input v-focus type="text" placeholder="这个输入框应该自动获得焦点">
    <br><br>
    <input type="text" placeholder="这个不会自动获得焦点">
  </div>
</template>

<script>
export default {
  name: 'FocusDirectiveDemo',
  directives: {
    // 定义一个名为 'focus' 的局部自定义指令
    focus: {
      // 当被绑定的元素挂载到 DOM 上时...
      mounted(el) {
        // 聚焦元素
        el.focus();
      }
    }
  }
}
</script>

<style scoped>
div {
  padding: 20px;
  font-family: Arial, sans-serif;
}
input {
  padding: 8px;
  margin: 5px;
}
</style>