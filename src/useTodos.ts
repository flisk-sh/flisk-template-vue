import { ref, watch } from 'vue'

export type Todo = { id: number; text: string; done: boolean }

// Projects that run on the same localhost port share their storage, so the name says whose it is.
const KEY = 'my-vue-app:todos'
const first: Todo[] = [
  { id: 1, text: 'Run this app on my computer', done: true },
  { id: 2, text: 'Change src/App.vue', done: false },
  { id: 3, text: 'Deploy it and send someone the link', done: false },
]

const isTodo = (t: Partial<Todo> | null) =>
  typeof t?.id === 'number' && typeof t.text === 'string' && typeof t.done === 'boolean'

function load(): Todo[] {
  try {
    const saved: unknown = JSON.parse(localStorage.getItem(KEY) ?? 'null')
    return Array.isArray(saved) ? saved.filter(isTodo) : first
  } catch {
    return first
  }
}

// The list is kept in this browser. Swap load() and the watch for calls to your API to share it.
export function useTodos() {
  const todos = ref(load())
  watch(todos, (list) => localStorage.setItem(KEY, JSON.stringify(list)), { deep: true })

  function add(text: string) {
    const id = Math.max(0, ...todos.value.map((t) => t.id)) + 1
    todos.value.push({ id, text: text.trim(), done: false })
  }
  return { todos, add }
}
