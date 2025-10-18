<template>
  <div class="login-container">
    <form @submit.prevent="handleSubmit" class="login-form">
      <h2>Вход в систему</h2>
      
      <div class="form-group">
        <label for="email">Email:</label>
        <input 
          type="email" 
          id="email" 
          v-model="email" 
          required 
          placeholder="Введите ваш email"
        />
      </div>
      
      <div class="form-group">
        <label for="password">Пароль:</label>
        <input 
          type="password" 
          id="password" 
          v-model="password" 
          required 
          placeholder="Введите ваш пароль"
        />
      </div>
      
      <div class="form-group">
        <button type="submit" :disabled="!isValid" class="login-button">
          Войти
        </button>
      </div>
      
      <div class="form-group">
        <a href="#" @click.prevent="handleForgotPassword" class="forgot-password">
          Забыли пароль?
        </a>
      </div>
    </form>
  </div>
</template>

<script>
export default {
  name: 'LoginForm',
  data() {
    return {
      email: '',
      password: ''
    }
  },
  computed: {
    isValid() {
      // Check if both email and password are filled
      return this.email.trim() !== '' && this.password.trim() !== ''
    }
  },
  methods: {
    handleSubmit() {
      // Basic validation
      if (!this.email || !this.password) {
        alert('Пожалуйста, заполните все поля')
        return
      }
      
      // Here you would typically send the login request to your backend
      console.log('Login attempt with:', {
        email: this.email,
        password: this.password
      })
      
      // Example of how you might emit a login event
      this.$emit('login', {
        email: this.email,
        password: this.password
      })
    },
    handleForgotPassword() {
      // Handle forgot password logic
      console.log('Forgot password clicked')
      // This could open a modal or redirect to a password reset page
    }
  }
}
</script>

<style scoped>
.login-container {
  display: flex;
  justify-content: center;
  align-items: center;
  min-height: 100vh;
  background-color: #f5f5f5;
}

.login-form {
  background: white;
  padding: 2rem;
  border-radius: 8px;
  box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
  width: 100%;
  max-width: 400px;
}

.login-form h2 {
  text-align: center;
  margin-bottom: 1.5rem;
  color: #333;
}

.form-group {
  margin-bottom: 1rem;
}

.form-group label {
  display: block;
  margin-bottom: 0.5rem;
  color: #555;
  font-weight: bold;
}

.form-group input {
  width: 100%;
  padding: 0.75rem;
  border: 1px solid #ddd;
  border-radius: 4px;
  font-size: 1rem;
  box-sizing: border-box;
}

.form-group input:focus {
  outline: none;
  border-color: #007bff;
  box-shadow: 0 0 0 2px rgba(0, 123, 255, 0.25);
}

.login-button {
  width: 100%;
  padding: 0.75rem;
  background-color: #007bff;
  color: white;
  border: none;
  border-radius: 4px;
  font-size: 1rem;
  cursor: pointer;
  transition: background-color 0.2s;
}

.login-button:hover:not(:disabled) {
  background-color: #0069d9;
}

.login-button:disabled {
  background-color: #6c757d;
  cursor: not-allowed;
}

.forgot-password {
  display: block;
  text-align: center;
  color: #007bff;
  text-decoration: none;
  margin-top: 1rem;
}

.forgot-password:hover {
  text-decoration: underline;
}
</style>