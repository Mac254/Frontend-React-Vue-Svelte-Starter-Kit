#!/bin/bash
# Universal Framework Starter (Svelte, Vue, React)
# ------------------------------------------------
# Usage: ./setup.sh <project-name> <framework>
# Examples: 
#   ./setup.sh myapp svelte
#   ./setup.sh myapp vue
#   ./setup.sh myapp react

set -e

if [ -z "$1" ] || [ -z "$2" ]; then
  echo "❌ Usage: ./setup.sh <project-name> <framework>"
  echo ""
  echo "Supported frameworks: svelte, vue, react"
  echo ""
  echo "Examples:"
  echo "  ./setup.sh myapp svelte"
  echo "  ./setup.sh myapp vue"
  echo "  ./setup.sh myapp react"
  exit 1
fi

PROJECT_NAME=$1
FRAMEWORK=$2
PROJECT_PATH="$(pwd)/$PROJECT_NAME"

# Validate framework
if [[ ! "$FRAMEWORK" =~ ^(svelte|vue|react)$ ]]; then
  echo "❌ Unknown framework: $FRAMEWORK"
  echo "Supported: svelte, vue, react"
  exit 1
fi

echo "🚀 Creating new $FRAMEWORK project at: $PROJECT_PATH"

# Create main folder structure
mkdir -p "$PROJECT_PATH"/{public,src/{components,pages,lib},styles}

cd "$PROJECT_PATH"

# === COMMON BASE FILES ===
cat <<EOT > tailwind.config.cjs
module.exports = {
  content: ["./index.html", "./src/**/*.{svelte,js,ts,vue,jsx,tsx}"],
  theme: { extend: {} },
  plugins: [],
};
EOT

cat <<EOT > postcss.config.cjs
module.exports = {
  plugins: {
    tailwindcss: {},
    autoprefixer: {},
  },
};
EOT

cat <<EOT > styles/tailwind.css
@tailwind base;
@tailwind components;
@tailwind utilities;
EOT

# === FRAMEWORK-SPECIFIC SETUP ===

if [ "$FRAMEWORK" = "svelte" ]; then
  cat <<EOT > package.json
{
  "name": "$PROJECT_NAME",
  "version": "1.0.0",
  "type": "module",
  "scripts": {
    "dev": "vite",
    "build": "vite build",
    "preview": "vite preview"
  },
  "devDependencies": {
    "svelte": "^4.0.0",
    "@sveltejs/vite-plugin-svelte": "^2.4.0",
    "vite": "^5.0.0",
    "tailwindcss": "3.4.18",
    "postcss": "^8.5.0",
    "autoprefixer": "^10.4.20",
    "gsap": "^3.12.2"
  }
}
EOT

  cat <<EOT > vite.config.js
import { svelte } from "@sveltejs/vite-plugin-svelte";
import path from "path";

export default {
  plugins: [svelte()],
  resolve: {
    alias: {
      "@components": path.resolve("./src/components"),
      "@pages": path.resolve("./src/pages"),
      "@lib": path.resolve("./src/lib")
    }
  }
};
EOT

  cat <<EOT > index.html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Svelte Starter</title>
  <link rel="stylesheet" href="/styles/tailwind.css">
</head>
<body class="bg-gray-50 text-gray-800">
  <div id="app"></div>
  <script type="module" src="/src/main.js"></script>
</body>
</html>
EOT

  cat <<EOT > src/main.js
import App from "./App.svelte";
const app = new App({ target: document.getElementById("app") });
export default app;
EOT

  cat <<EOT > src/App.svelte
<script>
  import Header from "@components/Header.svelte";
  import Counter from "@components/Counter.svelte";
  import TodoList from "@components/TodoList.svelte";
</script>

<div class="min-h-screen bg-gradient-to-br from-blue-50 to-indigo-100">
  <Header />
  
  <div class="max-w-6xl mx-auto px-4 py-12">
    <div class="grid md:grid-cols-2 gap-8">
      <Counter />
      <TodoList />
    </div>
  </div>
</div>
EOT

  cat <<EOT > src/components/Header.svelte
<script>
  import { onMount } from "svelte";
  import gsap from "gsap";

  onMount(() => {
    gsap.from("header", { opacity: 0, y: -30, duration: 0.8 });
  });
</script>

<header class="bg-white shadow-md">
  <div class="max-w-6xl mx-auto px-4 py-6">
    <h1 class="text-3xl font-bold text-blue-600">🚀 Svelte Starter</h1>
    <p class="text-gray-600 mt-2">Explore interactive components below</p>
  </div>
</header>
EOT

  cat <<EOT > src/components/Counter.svelte
<script>
  import gsap from "gsap";
  let count = 0;

  function increment() {
    count++;
    gsap.to(".count-display", { scale: 1.1, duration: 0.2 });
    gsap.to(".count-display", { scale: 1, duration: 0.2, delay: 0.2 });
  }

  function decrement() {
    count--;
  }

  function reset() {
    count = 0;
  }
</script>

<div class="bg-white rounded-lg shadow-lg p-8">
  <h2 class="text-2xl font-bold text-gray-800 mb-6">Counter Demo</h2>
  
  <div class="count-display text-6xl font-bold text-center text-blue-500 mb-8 py-4 bg-blue-50 rounded-lg">
    {count}
  </div>

  <div class="flex gap-4 flex-wrap">
    <button
      on:click={increment}
      class="flex-1 bg-blue-500 hover:bg-blue-600 text-white font-bold py-3 px-4 rounded-lg transition"
    >
      Increment +
    </button>
    <button
      on:click={decrement}
      class="flex-1 bg-red-500 hover:bg-red-600 text-white font-bold py-3 px-4 rounded-lg transition"
    >
      Decrement -
    </button>
    <button
      on:click={reset}
      class="flex-1 bg-gray-500 hover:bg-gray-600 text-white font-bold py-3 px-4 rounded-lg transition"
    >
      Reset
    </button>
  </div>
</div>
EOT

  cat <<EOT > src/components/TodoList.svelte
<script>
  let todos = [
    { id: 1, text: "Learn Svelte", done: true },
    { id: 2, text: "Build components", done: false },
    { id: 3, text: "Master animations", done: false }
  ];
  let inputValue = "";

  function addTodo() {
    if (inputValue.trim()) {
      todos = [...todos, { id: Date.now(), text: inputValue, done: false }];
      inputValue = "";
    }
  }

  function toggleTodo(id) {
    todos = todos.map(t => t.id === id ? { ...t, done: !t.done } : t);
  }

  function deleteTodo(id) {
    todos = todos.filter(t => t.id !== id);
  }
</script>

<div class="bg-white rounded-lg shadow-lg p-8">
  <h2 class="text-2xl font-bold text-gray-800 mb-6">Todo List</h2>

  <div class="flex gap-2 mb-6">
    <input
      bind:value={inputValue}
      on:keydown={(e) => e.key === 'Enter' && addTodo()}
      type="text"
      placeholder="Add a new todo..."
      class="flex-1 px-4 py-2 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500"
    />
    <button
      on:click={addTodo}
      class="bg-green-500 hover:bg-green-600 text-white font-bold py-2 px-6 rounded-lg transition"
    >
      Add
    </button>
  </div>

  <ul class="space-y-2">
    {#each todos as todo (todo.id)}
      <li class="flex items-center gap-3 p-3 bg-gray-50 rounded-lg hover:bg-gray-100 transition">
        <input
          type="checkbox"
          checked={todo.done}
          on:change={() => toggleTodo(todo.id)}
          class="w-5 h-5 cursor-pointer"
        />
        <span class={todo.done ? "line-through text-gray-400" : "text-gray-700"}>
          {todo.text}
        </span>
        <button
          on:click={() => deleteTodo(todo.id)}
          class="ml-auto text-red-500 hover:text-red-700 font-bold"
        >
          ✕
        </button>
      </li>
    {/each}
  </ul>
</div>
EOT

elif [ "$FRAMEWORK" = "vue" ]; then
  cat <<EOT > package.json
{
  "name": "$PROJECT_NAME",
  "version": "1.0.0",
  "type": "module",
  "scripts": {
    "dev": "vite",
    "build": "vite build",
    "preview": "vite preview"
  },
  "devDependencies": {
    "vue": "^3.4.0",
    "@vitejs/plugin-vue": "^5.0.0",
    "vite": "^5.0.0",
    "tailwindcss": "3.4.18",
    "postcss": "^8.5.0",
    "autoprefixer": "^10.4.20",
    "gsap": "^3.12.2"
  }
}
EOT

  cat <<EOT > vite.config.js
import vue from "@vitejs/plugin-vue";
import path from "path";

export default {
  plugins: [vue()],
  resolve: {
    alias: {
      "@components": path.resolve("./src/components"),
      "@pages": path.resolve("./src/pages"),
      "@lib": path.resolve("./src/lib")
    }
  }
};
EOT

  cat <<EOT > index.html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Vue Starter</title>
  <link rel="stylesheet" href="/styles/tailwind.css">
</head>
<body class="bg-gray-50 text-gray-800">
  <div id="app"></div>
  <script type="module" src="/src/main.js"></script>
</body>
</html>
EOT

  cat <<EOT > src/main.js
import { createApp } from "vue";
import App from "./App.vue";

createApp(App).mount("#app");
EOT

  cat <<EOT > src/App.vue
<template>
  <div class="min-h-screen bg-gradient-to-br from-green-50 to-emerald-100">
    <Header />
    
    <div class="max-w-6xl mx-auto px-4 py-12">
      <div class="grid md:grid-cols-2 gap-8">
        <Counter />
        <TodoList />
      </div>
    </div>
  </div>
</template>

<script setup>
import Header from "@components/Header.vue";
import Counter from "@components/Counter.vue";
import TodoList from "@components/TodoList.vue";
</script>
EOT

  cat <<EOT > src/components/Header.vue
<template>
  <header class="bg-white shadow-md">
    <div class="max-w-6xl mx-auto px-4 py-6">
      <h1 class="text-3xl font-bold text-green-600">🚀 Vue Starter</h1>
      <p class="text-gray-600 mt-2">Explore interactive components below</p>
    </div>
  </header>
</template>

<script setup>
import { onMounted } from "vue";
import gsap from "gsap";

onMounted(() => {
  gsap.from("header", { opacity: 0, y: -30, duration: 0.8 });
});
</script>
EOT

  cat <<EOT > src/components/Counter.vue
<template>
  <div class="bg-white rounded-lg shadow-lg p-8">
    <h2 class="text-2xl font-bold text-gray-800 mb-6">Counter Demo</h2>
    
    <div ref="countDisplay" class="text-6xl font-bold text-center text-green-500 mb-8 py-4 bg-green-50 rounded-lg">
      {{ count }}
    </div>

    <div class="flex gap-4 flex-wrap">
      <button
        @click="increment"
        class="flex-1 bg-green-500 hover:bg-green-600 text-white font-bold py-3 px-4 rounded-lg transition"
      >
        Increment +
      </button>
      <button
        @click="decrement"
        class="flex-1 bg-red-500 hover:bg-red-600 text-white font-bold py-3 px-4 rounded-lg transition"
      >
        Decrement -
      </button>
      <button
        @click="reset"
        class="flex-1 bg-gray-500 hover:bg-gray-600 text-white font-bold py-3 px-4 rounded-lg transition"
      >
        Reset
      </button>
    </div>
  </div>
</template>

<script setup>
import { ref } from "vue";
import gsap from "gsap";

const count = ref(0);
const countDisplay = ref(null);

function increment() {
  count.value++;
  gsap.to(countDisplay.value, { scale: 1.1, duration: 0.2 });
  gsap.to(countDisplay.value, { scale: 1, duration: 0.2, delay: 0.2 });
}

function decrement() {
  count.value--;
}

function reset() {
  count.value = 0;
}
</script>
EOT

  cat <<EOT > src/components/TodoList.vue
<template>
  <div class="bg-white rounded-lg shadow-lg p-8">
    <h2 class="text-2xl font-bold text-gray-800 mb-6">Todo List</h2>

    <div class="flex gap-2 mb-6">
      <input
        v-model="inputValue"
        @keydown.enter="addTodo"
        type="text"
        placeholder="Add a new todo..."
        class="flex-1 px-4 py-2 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-green-500"
      />
      <button
        @click="addTodo"
        class="bg-green-500 hover:bg-green-600 text-white font-bold py-2 px-6 rounded-lg transition"
      >
        Add
      </button>
    </div>

    <ul class="space-y-2">
      <li v-for="todo in todos" :key="todo.id" class="flex items-center gap-3 p-3 bg-gray-50 rounded-lg hover:bg-gray-100 transition">
        <input
          type="checkbox"
          :checked="todo.done"
          @change="toggleTodo(todo.id)"
          class="w-5 h-5 cursor-pointer"
        />
        <span :class="todo.done ? 'line-through text-gray-400' : 'text-gray-700'">
          {{ todo.text }}
        </span>
        <button
          @click="deleteTodo(todo.id)"
          class="ml-auto text-red-500 hover:text-red-700 font-bold"
        >
          ✕
        </button>
      </li>
    </ul>
  </div>
</template>

<script setup>
import { ref } from "vue";

const todos = ref([
  { id: 1, text: "Learn Vue", done: true },
  { id: 2, text: "Build components", done: false },
  { id: 3, text: "Master animations", done: false }
]);
const inputValue = ref("");

function addTodo() {
  if (inputValue.value.trim()) {
    todos.value.push({ id: Date.now(), text: inputValue.value, done: false });
    inputValue.value = "";
  }
}

function toggleTodo(id) {
  const todo = todos.value.find(t => t.id === id);
  if (todo) todo.done = !todo.done;
}

function deleteTodo(id) {
  todos.value = todos.value.filter(t => t.id !== id);
}
</script>
EOT

elif [ "$FRAMEWORK" = "react" ]; then
  cat <<EOT > package.json
{
  "name": "$PROJECT_NAME",
  "version": "1.0.0",
  "type": "module",
  "scripts": {
    "dev": "vite",
    "build": "vite build",
    "preview": "vite preview"
  },
  "dependencies": {
    "react": "^18.2.0",
    "react-dom": "^18.2.0"
  },
  "devDependencies": {
    "@vitejs/plugin-react": "^4.2.0",
    "vite": "^5.0.0",
    "tailwindcss": "3.4.18",
    "postcss": "^8.5.0",
    "autoprefixer": "^10.4.20",
    "gsap": "^3.12.2"
  }
}
EOT

  cat <<EOT > vite.config.js
import react from "@vitejs/plugin-react";
import path from "path";

export default {
  plugins: [react()],
  resolve: {
    alias: {
      "@components": path.resolve("./src/components"),
      "@pages": path.resolve("./src/pages"),
      "@lib": path.resolve("./src/lib")
    }
  }
};
EOT

  cat <<EOT > index.html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>React Starter</title>
  <link rel="stylesheet" href="/styles/tailwind.css">
</head>
<body class="bg-gray-50 text-gray-800">
  <div id="app"></div>
  <script type="module" src="/src/main.jsx"></script>
</body>
</html>
EOT

  cat <<EOT > src/main.jsx
import React from "react";
import ReactDOM from "react-dom/client";
import App from "./App";

ReactDOM.createRoot(document.getElementById("app")).render(
  <React.StrictMode>
    <App />
  </React.StrictMode>
);
EOT

  cat <<EOT > src/App.jsx
import Header from "@components/Header";
import Counter from "@components/Counter";
import TodoList from "@components/TodoList";

export default function App() {
  return (
    <div className="min-h-screen bg-gradient-to-br from-purple-50 to-pink-100">
      <Header />
      
      <div className="max-w-6xl mx-auto px-4 py-12">
        <div className="grid md:grid-cols-2 gap-8">
          <Counter />
          <TodoList />
        </div>
      </div>
    </div>
  );
}
EOT

  cat <<EOT > src/components/Header.jsx
import { useEffect, useRef } from "react";
import gsap from "gsap";

export default function Header() {
  const headerRef = useRef(null);

  useEffect(() => {
    gsap.from(headerRef.current, { opacity: 0, y: -30, duration: 0.8 });
  }, []);

  return (
    <header ref={headerRef} className="bg-white shadow-md">
      <div className="max-w-6xl mx-auto px-4 py-6">
        <h1 className="text-3xl font-bold text-purple-600">🚀 React Starter</h1>
        <p className="text-gray-600 mt-2">Explore interactive components below</p>
      </div>
    </header>
  );
}
EOT

  cat <<EOT > src/components/Counter.jsx
import { useState, useRef } from "react";
import gsap from "gsap";

export default function Counter() {
  const [count, setCount] = useState(0);
  const displayRef = useRef(null);

  function increment() {
    setCount(count + 1);
    gsap.to(displayRef.current, { scale: 1.1, duration: 0.2 });
    gsap.to(displayRef.current, { scale: 1, duration: 0.2, delay: 0.2 });
  }

  function decrement() {
    setCount(count - 1);
  }

  function reset() {
    setCount(0);
  }

  return (
    <div className="bg-white rounded-lg shadow-lg p-8">
      <h2 className="text-2xl font-bold text-gray-800 mb-6">Counter Demo</h2>
      
      <div
        ref={displayRef}
        className="text-6xl font-bold text-center text-purple-500 mb-8 py-4 bg-purple-50 rounded-lg"
      >
        {count}
      </div>

      <div className="flex gap-4 flex-wrap">
        <button
          onClick={increment}
          className="flex-1 bg-purple-500 hover:bg-purple-600 text-white font-bold py-3 px-4 rounded-lg transition"
        >
          Increment +
        </button>
        <button
          onClick={decrement}
          className="flex-1 bg-red-500 hover:bg-red-600 text-white font-bold py-3 px-4 rounded-lg transition"
        >
          Decrement -
        </button>
        <button
          onClick={reset}
          className="flex-1 bg-gray-500 hover:bg-gray-600 text-white font-bold py-3 px-4 rounded-lg transition"
        >
          Reset
        </button>
      </div>
    </div>
  );
}
EOT

  cat <<EOT > src/components/TodoList.jsx
import { useState } from "react";

export default function TodoList() {
  const [todos, setTodos] = useState([
    { id: 1, text: "Learn React", done: true },
    { id: 2, text: "Build components", done: false },
    { id: 3, text: "Master animations", done: false }
  ]);
  const [inputValue, setInputValue] = useState("");

  function addTodo() {
    if (inputValue.trim()) {
      setTodos([...todos, { id: Date.now(), text: inputValue, done: false }]);
      setInputValue("");
    }
  }

  function toggleTodo(id) {
    setTodos(todos.map(t => t.id === id ? { ...t, done: !t.done } : t));
  }

  function deleteTodo(id) {
    setTodos(todos.filter(t => t.id !== id));
  }

  return (
    <div className="bg-white rounded-lg shadow-lg p-8">
      <h2 className="text-2xl font-bold text-gray-800 mb-6">Todo List</h2>

      <div className="flex gap-2 mb-6">
        <input
          value={inputValue}
          onChange={(e) => setInputValue(e.target.value)}
          onKeyDown={(e) => e.key === "Enter" && addTodo()}
          type="text"
          placeholder="Add a new todo..."
          className="flex-1 px-4 py-2 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-purple-500"
        />
        <button
          onClick={addTodo}
          className="bg-green-500 hover:bg-green-600 text-white font-bold py-2 px-6 rounded-lg transition"
        >
          Add
        </button>
      </div>

      <ul className="space-y-2">
        {todos.map(todo => (
          <li
            key={todo.id}
            className="flex items-center gap-3 p-3 bg-gray-50 rounded-lg hover:bg-gray-100 transition"
          >
            <input
              type="checkbox"
              checked={todo.done}
              onChange={() => toggleTodo(todo.id)}
              className="w-5 h-5 cursor-pointer"
            />
            <span className={todo.done ? "line-through text-gray-400" : "text-gray-700"}>
              {todo.text}
            </span>
            <button
              onClick={() => deleteTodo(todo.id)}
              className="ml-auto text-red-500 hover:text-red-700 font-bold"
            >
              ✕
            </button>
          </li>
        ))}
      </ul>
    </div>
  );
}
EOT

fi

# === INSTALL DEPENDENCIES ===
echo "📦 Installing dependencies..."
pnpm install

echo "✅ $FRAMEWORK project created successfully!"
echo "👉 Next steps:"
echo "   cd $PROJECT_NAME"
echo "   pnpm dev"
echo ""
echo "📚 Included components:"
echo "   - Header: Animated entrance with GSAP"
echo "   - Counter: State management with animation"
echo "   - TodoList: Full CRUD operations"

