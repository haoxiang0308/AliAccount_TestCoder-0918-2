import { createApp } from 'vue';
import FocusInputDirective from './focus-input-directive.vue';
import { focusDirective } from './focusDirective.js';

// Create the Vue application
const app = createApp(FocusInputDirective);

// Register the focus directive globally
app.directive('focus', focusDirective);

// Mount the application
app.mount('#app');