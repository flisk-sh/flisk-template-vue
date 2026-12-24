<script setup lang="ts">
import { ref } from 'vue'
import { useTodos } from './useTodos'

const { todos, add } = useTodos()
const text = ref('')

function submit() {
  if (!text.value.trim()) return
  add(text.value)
  text.value = ''
}
</script>

<template>
  <main>
    <h1>My Vue app</h1>
    <p>This list is kept in your browser. Edit <code>src/App.vue</code> to make the page yours.</p>
    <section aria-label="To-do list">
      <ul>
        <li v-for="todo in todos" :key="todo.id">
          <label>
            <input v-model="todo.done" type="checkbox" />
            <span :class="{ done: todo.done }">{{ todo.text }}</span>
          </label>
        </li>
      </ul>
      <form @submit.prevent="submit">
        <input v-model="text" aria-label="New to-do" placeholder="What is next?" maxlength="200" />
        <button type="submit">Add</button>
      </form>
    </section>
  </main>
</template>
