<!-- components/EQzNJS3v.vue -->
<template>
  <div>
    <p>下面的输入框在页面加载时会自动获得焦点:</p>
    <input v-focus type="text" placeholder="我应该有焦点" />
    <p>下面的输入框是普通的:</p>
    <input type="text" placeholder="我是普通的" />
  </div>
</template>

<script>
import focusDirective from '../directives/focusDirective';

export default {
  name: 'EQzNJS3v',
  directives: {
    focus: focusDirective
  }
};
</script>