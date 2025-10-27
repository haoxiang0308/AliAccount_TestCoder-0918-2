// Global Vue focus directive
// This can be registered globally in your main.js file

const focusDirective = {
  mounted(el, binding) {
    // If a value is passed to the directive, use it as a delay
    const delay = binding.value || 0;
    
    setTimeout(() => {
      el.focus();
      
      // Optionally select all text in the input
      if (binding.arg === 'select') {
        el.select();
      }
    }, delay);
  }
};

// For Vue 3, you can also define it with additional hooks
const focusDirectiveEnhanced = {
  mounted(el, binding) {
    applyFocus(el, binding);
  },
  updated(el, binding) {
    // Re-apply focus if the binding value changes
    if (binding.value !== binding.oldValue) {
      applyFocus(el, binding);
    }
  }
};

function applyFocus(el, binding) {
  const shouldFocus = binding.value !== false;
  const delay = binding.arg ? parseInt(binding.arg) : 0;
  
  if (shouldFocus) {
    setTimeout(() => {
      el.focus();
      
      // Optionally select all text
      if (binding.modifiers.select) {
        el.select();
      }
      // Optionally move cursor to end
      else if (binding.modifiers.end) {
        el.setSelectionRange(el.value.length, el.value.length);
      }
    }, delay);
  }
}

export { focusDirective, focusDirectiveEnhanced };