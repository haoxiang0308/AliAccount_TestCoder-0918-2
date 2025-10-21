<template>
  <div class="container">
    <h2>Vue 自定义聚焦指令示例</h2>
    <div class="input-group">
      <label>使用自定义聚焦指令的输入框:</label>
      <input v-focus type="text" placeholder="这个输入框会自动获得焦点" />
    </div>
    <div class="input-group">
      <label>普通输入框:</label>
      <input type="text" placeholder="这个输入框不会自动获得焦点" />
    </div>
  </div>
</template>

<script>
export default {
  name: 'FocusInputDirective',
  directives: {
    focus: {
      // 当绑定元素插入到 DOM 中时...
      mounted(el) {
        // 聚焦元素
        el.focus()
      }
    }
  }
}
</script>

<style scoped>
.container {
  max-width: 500px;
  margin: 20px auto;
  padding: 20px;
  font-family: Arial, sans-serif;
}

.input-group {
  margin-bottom: 20px;
}

label {
  display: block;
  margin-bottom: 5px;
  font-weight: bold;
  color: #333;
}

input {
  width: 100%;
  padding: 10px;
  border: 1px solid #ccc;
  border-radius: 4px;
  font-size: 16px;
  box-sizing: border-box;
}

input:focus {
  border-color: #409eff;
  outline: none;
  box-shadow: 0 0 5px rgba(64, 158, 255, 0.5);
}

h2 {
  text-align: center;
  color: #333;
  margin-bottom: 30px;
}
</style>

