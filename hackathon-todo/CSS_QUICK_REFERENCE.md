# CSS Animation & Styling Quick Reference

## 🎨 Color Variables (globals.css)

```css
:root {
  --background: #0f0f0f;      /* Main bg */
  --foreground: #f5f5f5;      /* Main text */
  --primary: #1a1a1a;         /* Card bg */
  --secondary: #2a2a2a;       /* Secondary bg */
  --accent: #404040;          /* Hover/focus */
  --border: #333333;          /* Borders */
  --text-primary: #f5f5f5;    /* Primary text */
  --text-secondary: #c0c0c0;  /* Secondary text */
  --success: #10b981;         /* Green */
  --error: #ef4444;           /* Red */
  --warning: #f59e0b;         /* Yellow */
}
```

---

## ✨ Animation Classes

### Entry Animations
```html
<!-- Fade in -->
<div class="animate-fadeIn"></div>

<!-- Slide up from bottom -->
<div class="animate-slideInUp"></div>

<!-- Slide down from top -->
<div class="animate-slideInDown"></div>

<!-- Slide from left -->
<div class="animate-slideInLeft"></div>

<!-- Slide from right -->
<div class="animate-slideInRight"></div>

<!-- Scale up from center -->
<div class="animate-scaleIn"></div>
```

### Continuous Animations
```html
<!-- Float up/down -->
<div class="animate-float"></div>

<!-- Glow effect -->
<div class="animate-glow"></div>

<!-- Pulse (opacity) -->
<div class="animate-pulse"></div>

<!-- Shimmer (loading) -->
<div class="animate-shimmer"></div>
```

### With Delays
```html
<!-- Add stagger effect to list items -->
<div style="animationDelay: '0s'">Item 1</div>
<div style="animationDelay: '50ms'">Item 2</div>
<div style="animationDelay: '100ms'">Item 3</div>
```

---

## 🔘 Button Styles

### Primary Buttons
```html
<button class="btn-primary">Click me</button>

<!-- With icon -->
<button class="btn-primary flex items-center gap-2">
  <svg>...</svg>
  Button
</button>

<!-- Loading state -->
<button class="btn-primary" disabled>
  <span class="inline-block w-4 h-4 border-2 border-gray-300 border-t-white rounded-full animate-spin" />
  Loading...
</button>
```

### Success/Danger Buttons
```html
<button class="btn-success">Success</button>
<button class="btn-danger">Danger</button>
```

---

## 📦 Card Styles

### Basic Card
```html
<div class="bg-gradient-to-br from-gray-900 to-black border border-gray-700 rounded-xl p-6 shadow-xl">
  Card content
</div>
```

### Hover Lift Card
```html
<div class="hover-lift bg-gradient-to-br from-gray-900 to-black border border-gray-700 rounded-xl p-4">
  Content
</div>
```

### Card with Shadow
```html
<div class="card-shadow bg-gray-900 rounded-lg p-4"></div>
<div class="card-shadow-lg bg-gray-900 rounded-lg p-4"></div>
<div class="card-shadow-xl bg-gray-900 rounded-lg p-4"></div>
```

---

## 📝 Form Elements

### Input Focus Styling
```css
input:focus {
  border-color: var(--text-secondary);
  background-color: var(--secondary);
  box-shadow: 0 0 0 3px rgba(192, 192, 192, 0.1);
}
```

### Input Classes
```html
<input 
  type="text"
  class="w-full px-4 py-3 bg-gray-800 border border-gray-600 
         text-white placeholder-gray-500 rounded-lg 
         focus:outline-none focus:border-gray-400 
         focus:ring-2 focus:ring-gray-500/30 
         transition-all duration-300"
/>
```

### Textarea
```html
<textarea 
  rows="3"
  class="w-full px-4 py-3 bg-gray-800 border border-gray-600 
         text-white placeholder-gray-500 rounded-lg 
         focus:outline-none focus:border-gray-400 
         focus:ring-2 focus:ring-gray-500/30 
         transition-all duration-300 resize-none"
></textarea>
```

---

## 🎯 Message/Chat Styling

### User Message
```html
<div class="max-w-xl px-5 py-3 rounded-xl border 
            bg-gradient-to-r from-gray-700 to-gray-800 
            text-white border-gray-600 rounded-br-none">
  User message
</div>
```

### Assistant Message
```html
<div class="max-w-xl px-5 py-3 rounded-xl border 
            bg-gradient-to-r from-gray-900 to-gray-950 
            text-gray-200 border-gray-700 rounded-bl-none">
  Assistant message
</div>
```

### Typing Indicator
```html
<div class="flex gap-2">
  <div class="w-2 h-2 bg-gray-500 rounded-full animate-bounce" />
  <div class="w-2 h-2 bg-gray-500 rounded-full animate-bounce" style="animationDelay: '0.1s'" />
  <div class="w-2 h-2 bg-gray-500 rounded-full animate-bounce" style="animationDelay: '0.2s'" />
</div>
```

---

## 🎨 Gradient Examples

### Background Gradients
```html
<!-- Horizontal -->
<div class="bg-gradient-to-r from-gray-700 to-gray-800"></div>

<!-- Vertical -->
<div class="bg-gradient-to-b from-black to-gray-900"></div>

<!-- Diagonal -->
<div class="bg-gradient-to-br from-gray-900 to-black"></div>
```

### Text Gradients
```html
<h1 class="bg-gradient-to-r from-gray-200 to-gray-500 bg-clip-text text-transparent">
  Gradient Text
</h1>
```

---

## 🎭 Transition Classes

### Smooth Transitions
```html
<!-- Smooth all properties -->
<div class="transition-smooth">Hover me</div>

<!-- Fast transitions -->
<div class="transition-fast">Hover me</div>

<!-- Custom duration -->
<div class="transition-all duration-300">Hover me</div>
```

---

## 🔍 Focus & Hover States

### Input Focus
```css
input:focus {
  outline: none;
  border-color: var(--text-secondary);
  ring: 2px rgba(192, 192, 192, 0.1);
}
```

### Button Hover
```html
<button class="hover:from-gray-600 hover:to-gray-700 
              hover:shadow-lg hover:shadow-gray-600/30 
              transform hover:translate-y-[-2px] 
              active:translate-y-0">
  Hover me
</button>
```

### Link Hover
```html
<a class="text-gray-400 hover:text-white 
       transition-colors duration-300">
  Link
</a>
```

---

## 📊 Badge/Alert Styles

### Success Alert
```html
<div class="p-4 rounded-lg bg-green-900/20 border border-green-700/50">
  <p class="text-green-300 text-sm font-medium">Success!</p>
</div>
```

### Error Alert
```html
<div class="p-4 rounded-lg bg-red-900/20 border border-red-700/50">
  <p class="text-red-300 text-sm font-medium">Error!</p>
</div>
```

### Info Alert
```html
<div class="p-4 rounded-lg bg-blue-900/20 border border-blue-700/50">
  <p class="text-blue-300 text-sm font-medium">Info</p>
</div>
```

---

## 🎬 Loading States

### Spinner
```html
<span class="inline-block w-4 h-4 border-2 border-gray-300 
            border-t-white rounded-full animate-spin" />
```

### Skeleton/Shimmer
```html
<div class="animate-shimmer bg-gradient-to-r from-gray-700 to-gray-600"></div>
```

### Pulse
```html
<div class="animate-pulse"></div>
```

---

## 📐 Spacing Reference

### Using Tailwind Utilities
```html
<!-- Padding -->
<div class="p-4">    <!-- 16px -->
<div class="px-4">   <!-- x-axis -->
<div class="py-4">   <!-- y-axis -->

<!-- Margin -->
<div class="m-4">
<div class="mx-auto">

<!-- Gap (flex/grid) -->
<div class="flex gap-4">
```

---

## 🎯 Common Patterns

### Hero Section
```html
<div class="bg-gradient-to-r from-gray-900 via-black to-gray-900 
            border-b border-gray-700 py-12">
  <div class="max-w-7xl mx-auto px-4">
    <!-- Content -->
  </div>
</div>
```

### Card Grid
```html
<div class="grid lg:grid-cols-3 gap-8">
  <div class="bg-gradient-to-br from-gray-900 to-black 
              border border-gray-700 rounded-xl p-6">
    Card
  </div>
</div>
```

### Responsive Container
```html
<div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
  Responsive content
</div>
```

---

## 🔄 Hover Effects

### Lift Effect
```html
<div class="hover:translate-y-[-4px] 
           hover:shadow-lg hover:shadow-gray-700/20 
           transition-all duration-300">
  Lift on hover
</div>
```

### Glow Effect
```html
<div class="hover:shadow-lg hover:shadow-gray-600/50 
           transition-all duration-300">
  Glow on hover
</div>
```

---

## 📱 Responsive Patterns

### Mobile First
```html
<!-- Mobile: 1 column, tablet: 2, desktop: 3 -->
<div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-4">
  <div>Item</div>
</div>
```

### Responsive Navbar
```html
<!-- Shown on mobile only -->
<button class="md:hidden">Menu</button>

<!-- Hidden on mobile -->
<div class="hidden md:flex">Desktop Menu</div>
```

---

**Pro Tips:**
- Use `animate-slideInUp` for page loads
- Use `animate-float` for icons/badges
- Use `card-shadow-lg` for important cards
- Always add `transition-all duration-300` for smooth interactions
- Use opacity variants like `opacity-50` for disabled states
