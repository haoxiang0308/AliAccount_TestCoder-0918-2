import { StrictMode } from 'react'
import { createRoot } from 'react-dom/client'
import './index.css'
import RandomTodoComponent from './RandomTodoComponent.tsx'

createRoot(document.getElementById('root')!).render(
  <StrictMode>
    <RandomTodoComponent />
  </StrictMode>,
)
