# Компонент формы входа Vue.js

Этот компонент представляет собой простую форму входа, созданную с использованием Vue 3 Composition API.

## Функции

- Поля для ввода логина и пароля
- Валидация обязательных полей
- Обработка состояния загрузки
- Отображение ошибок

## Использование

1. Скопируйте файл `LoginForm.vue` в ваш проект.
2. Импортируйте компонент в нужном месте:

```javascript
import LoginForm from './components/LoginForm.vue'
```

3. Зарегистрируйте компонент и используйте его в шаблоне:

```vue
<template>
  <LoginForm />
</template>

<script>
import LoginForm from './components/LoginForm.vue'

export default {
  components: {
    LoginForm
  }
}
</script>
```

## Настройка

Для интеграции с реальным API аутентификации, измените логику в функции `handleSubmit` в секции `<script>`.

В текущей реализации для демонстрации используется тестовая проверка:
- Логин: `admin`
- Пароль: `password`