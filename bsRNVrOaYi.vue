<template>
  <div>
    <h2>Vue Focus Input Directive Example</h2>
    <p>Type something in the inputs below:</p>
    <input v-focus type="text" placeholder="This input will be focused automatically on mount" />
    <br><br>
    <input type="text" placeholder="This input will not be focused automatically" />
    <br><br>
    <button @click="focusSecondInput">Focus Second Input</button>
    <input ref="secondInput" type="text" placeholder="Click button to focus this input" />
  </div>
</template>

<script>
export default {
  name: 'FocusInputDirective',
  directives: {
    focus: {
      // Directive definition for auto-focusing on mount
      mounted(el) {
        el.focus();
      }
    }
  },
  methods: {
    focusSecondInput() {
      // Method to focus the second input when button is clicked
      this.$refs.secondInput.focus();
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
  padding: 10px;
  font-size: 16px;
  border: 2px solid #ccc;
  border-radius: 4px;
}

input:focus {
  border-color: #42b983;
  outline: none;
  box-shadow: 0 0 5px rgba(66, 185, 131, 0.5);
}
</style>