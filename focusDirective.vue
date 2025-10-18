<template>
  <div>
    <h2>Vue自定义指令示例 - 聚焦输入框</h2>
    <input v-focus type="text" placeholder="这个输入框会在挂载时自动获得焦点" />
    <br><br>
    <input type="text" placeholder="这个输入框没有使用自定义指令" />
  </div>
</template>

<script>
export default {
  name: 'FocusDirectiveDemo',
  directives: {
    // 定义名为 'focus' 的自定义指令
    focus: {
      // 当被绑定的元素挂载到DOM中时...
      mounted(el) {
        // 聚焦元素
        el.focus()
      }
    }
  },
  // Vue 2 的写法
  // directives: {
  //   focus: {
  //     inserted: function (el) {
  //       el.focus()
  //     }
  //   }
  // }
}
</script>

<style scoped>
div {
  padding: 20px;
  font-family: Arial, sans-serif;
}

input {
  padding: 10px;
  margin: 10px;
  border: 2px solid #ccc;
  border-radius: 4px;
}

input:focus {
  border-color: #409eff;
  outline: none;
}
</style>