<template>
  <div>
    <input v-focus placeholder="I will be focused automatically" />
    <input placeholder="I am a normal input" />
  </div>
</template>

<script>
import focus from './directives/focus';

export default {
  name: 'App',
  directives: {
    focus
  }
}
</script>
</template>
</file>