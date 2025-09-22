<template>
  <div class="login-form">
    <h2>Вход в систему</h2>
    <form @submit.prevent="handleSubmit">
      <div class="form-group">
        <label for="username">Логин:</label>
        <input 
          id="username"
          v-model="form.username"
          type="text" 
          required 
        />
      </div>
      
      <div class="form-group">
        <label for="password">Пароль:</label>
        <input 
          id="password"
          v-model="form.password"
          type="password" 
          required 
        />
      </div>
      
      <button type="submit" :disabled="isLoading">
        {{ isLoading ? 'Вход...' : 'Войти' }}
      </button>
      
      <div v-if="error" class="error">
        {{ error }}
      </div>
    </form>
  </div>
</template>

<script>
import { ref, reactive } from 'vue';

export default {
  name: 'LoginForm',
  setup() {
    // Состояние формы
    const form = reactive({
      username: '',
      password: ''
    });
    
    // Состояние загрузки
    const isLoading = ref(false);
    
    // Сообщение об ошибке
    const error = ref('');
    
    // Обработчик отправки формы
    const handleSubmit = async () => {
      isLoading.value = true;
      error.value = '';
      
      try {
        // Здесь будет логика аутентификации
        // Например, вызов API для проверки учетных данных
        await new Promise(resolve => setTimeout(resolve, 1000)); // Имитация API вызова
        
        // Проверка учетных данных (для демонстрации)
        if (form.username === 'admin' && form.password === 'password') {
          console.log('Успешный вход:', form.username);
          // Здесь можно вызвать store или router для перехода на другую страницу
        } else {
          throw new Error('Неверный логин или пароль');
        }
      } catch (err) {
        error.value = err.message || 'Произошла ошибка при входе';
      } finally {
        isLoading.value = false;
      }
    };
    
    return {
      form,
      isLoading,
      error,
      handleSubmit
    };
  }
};
</script>

<style scoped>
.login-form {
  max-width: 400px;
  margin: 50px auto;
  padding: 20px;
  border: 1px solid #ddd;
  border-radius: 8px;
  box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
  font-family: Arial, sans-serif;
}

.form-group {
  margin-bottom: 15px;
}

label {
  display: block;
  margin-bottom: 5px;
  font-weight: bold;
}

input {
  width: 100%;
  padding: 10px;
  border: 1px solid #ccc;
  border-radius: 4px;
  box-sizing: border-box;
}

button {
  width: 100%;
  padding: 12px;
  background-color: #007bff;
  color: white;
  border: none;
  border-radius: 4px;
  cursor: pointer;
  font-size: 16px;
}

button:hover:not(:disabled) {
  background-color: #0056b3;
}

button:disabled {
  background-color: #6c757d;
  cursor: not-allowed;
}

.error {
  margin-top: 15px;
  padding: 10px;
  background-color: #f8d7da;
  color: #721c24;
  border: 1px solid #f5c6cb;
  border-radius: 4px;
}
</style>