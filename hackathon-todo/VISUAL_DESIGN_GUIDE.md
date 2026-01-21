# 🎨 Visual Design Guide - Color & Component Showcase

## 🎯 Quick Visual Reference

This guide provides visual examples of all colors, components, and styles used in the redesigned UI.

---

## 🎨 Color Palette

### Primary Colors
```
████████████ #0f0f0f - Black (Main Background)
████████████ #1a1a1a - Dark Grey (Primary Cards)
████████████ #2a2a2a - Medium Grey (Secondary)
████████████ #3a3a3a - Light Grey (Accents)
████████████ #404040 - Lighter Grey (Borders)
████████████ #f5f5f5 - Light Text (Primary)
████████████ #c0c0c0 - Light Grey Text (Secondary)
```

### Status Colors
```
████████████ #10b981 - Green (Success)
████████████ #ef4444 - Red (Error)
████████████ #f59e0b - Yellow (Warning)
████████████ #3b82f6 - Blue (Info)
```

---

## 📦 Component Examples

### Buttons

#### Primary Button
```
┌─────────────────┐
│   Primary Button │
└─────────────────┘
Background: Gradient grey
Hover: Brighter grey + lift
Active: No lift
Icon Support: Yes
Loading State: Spinner
Disabled: Opacity 50%
```

#### Success Button
```
┌─────────────────┐
│   Success Button │
└─────────────────┘
Background: Gradient green
Hover: Darker green + glow
Icon Support: Yes
Used For: Confirmations
```

#### Danger Button
```
┌─────────────────┐
│   Danger Button  │
└─────────────────┘
Background: Gradient red
Hover: Darker red + glow
Icon Support: Yes
Used For: Destructive actions
```

---

### Cards

#### Basic Card
```
┌──────────────────────────────────────┐
│ Card Title                           │
│                                      │
│ Card content goes here               │
│                                      │
│ Background: Dark grey gradient       │
│ Border: Subtle grey line             │
│ Shadow: Light shadow                 │
└──────────────────────────────────────┘
```

#### Hover Card (Lift Effect)
```
    ╔════════════════════════════════════════╗
    ║ Card Title                             ║
    ║                                        ║
    ║ On hover: Lifts up 4px                 ║
    ║ Shadow gets stronger                   ║
    ║ Border becomes slightly brighter       ║
    ╚════════════════════════════════════════╝
```

#### Alert Card - Success
```
┌──────────────────────────────────────┐
│ ✓ Success Message                    │
│ Background: Dark green (opacity 20%) │
│ Border: Green line                   │
│ Text: Green color                    │
└──────────────────────────────────────┘
```

#### Alert Card - Error
```
┌──────────────────────────────────────┐
│ ✗ Error Message                      │
│ Background: Dark red (opacity 20%)   │
│ Border: Red line                     │
│ Text: Red color                      │
└──────────────────────────────────────┘
```

---

### Form Inputs

#### Text Input (Normal)
```
Email
┌─────────────────────────────────┐
│ you@example.com                 │
└─────────────────────────────────┘
Background: Dark grey
Border: Grey
Text: Light grey
```

#### Text Input (Focus)
```
Email
┌─────────────────────────────────┐
│ you@example.com                 │  ← Bright blue ring
└─────────────────────────────────┘
Background: Medium grey
Border: Light grey
Text: White
Ring: Blue glow
```

#### Text Input (Disabled)
```
Email
┌─────────────────────────────────┐
│ disabled@example.com            │
└─────────────────────────────────┘
Background: Dark grey (dimmed)
Border: Dark grey
Text: Dim grey
Cursor: Not allowed
Opacity: 50%
```

#### Text Input with Icon
```
Email
┌──────────────────────────────────────┐
│ you@example.com                    [✉]│
└──────────────────────────────────────┘
Icon on right (4px padding)
Color: Grey (matches text)
```

---

### Messages

#### User Message (Chat)
```
                ┌────────────────────┐
                │ Hello! Create a    │
                │ task for me        │
                │ 2:34 PM            │
                └────────────────────┘
Background: Dark grey gradient
Border: Grey
Alignment: Right
Avatar: Profile icon (right)
```

#### Assistant Message (Chat)
```
┌──────────────────────────────┐
│ [AI] I'll help you with      │
│ that. Let me create a task.  │
│ 2:34 PM                      │
└──────────────────────────────┘
Background: Darker grey gradient
Border: Dark grey
Alignment: Left
Avatar: AI icon (left)
```

#### Loading Indicator
```
[●●●]  ← Animated bouncing dots
Typing...
Background: Dark grey
Color: Grey
Animation: Bounce (infinite)
Duration: 0.8s per cycle
```

---

### Task Components

#### Task Card (Incomplete)
```
┌──────────────────────────────────────┐
│ ☐ Buy Groceries                  [X] │
│   Get milk, eggs, and cheese        │
│   📅 Jan 15, 2025                   │
│                                     │
│ Hover: Lifts up, delete shows      │
└──────────────────────────────────────┘
Checkbox: Shows check when complete
Icon: Calendar icon with date
Delete: Hidden until hover
Animation: Smooth transitions
```

#### Task Card (Complete)
```
┌──────────────────────────────────────┐
│ ✓ Buy Groceries                  [X] │
│   Get milk, eggs, and cheese        │
│   📅 Jan 15, 2025                   │
│   ✓ Completed                       │
└──────────────────────────────────────┘
Strikethrough: Faded text
Badge: Green "Completed" badge
Checkbox: Checked with green
Animation: Fade effect
```

---

### Navigation

#### Navbar Layout
```
┌─────────────────────────────────────────────┐
│ [✓] TaskAI    Dashboard    AI Chat   Logout │
└─────────────────────────────────────────────┘
Background: Black with backdrop blur
Logo: Gradient button with checkmark
Links: Hover changes color
Logout: Red gradient button
Mobile: Hamburger menu appears
```

#### Mobile Navbar
```
┌──────────────────────────┐
│ [✓] TaskAI         [☰]   │
└──────────────────────────┘

Menu Expanded:
├─ Dashboard
├─ AI Chat
└─ Logout
```

---

### Statistics Dashboard

#### Stats Card
```
    ┌─────────────────┐
    │       5         │  ← Big number
    │  Total Tasks    │  ← Label
    └─────────────────┘
Background: Dark grey
Border: Subtle grey
Hover: Brighter border
Size: 100px × 80px
```

#### Progress Bar
```
Overall Progress
████████████░░░░░░░░  60%
Color: Gradient green
Background: Dark grey
Height: 8px
Radius: Full
Animation: Width transition
```

---

## ✨ Animation Showcase

### 1. Fade In
```
0ms:    Opacity 0%
150ms:  Opacity 50%
300ms:  Opacity 100% ✓
Duration: 300ms
Easing: ease-in-out
```

### 2. Slide Up
```
0ms:    Y: 20px, Opacity 0%
200ms:  Y: 10px, Opacity 75%
400ms:  Y: 0px, Opacity 100% ✓
Duration: 400ms
Easing: ease-out
```

### 3. Bounce Animation
```
0ms:    Transform: scale(1)
50ms:   Transform: scale(1.05)
100ms:  Transform: scale(1) ✓
Repeats: infinite
Duration: 1s per cycle
```

### 4. Hover Lift
```
Normal:  Transform: translateY(0)
Hover:   Transform: translateY(-4px)
Shadow:  0px → 12px shadow
Duration: 300ms
Easing: ease-out
```

### 5. Loading Spinner
```
0%:     rotate(0deg)
100%:   rotate(360deg) ✓
Duration: 1s
Repeats: infinite
```

---

## 🎯 Typography Styles

### Heading 1
```
Dashboard
Font: System font
Size: 2.25rem (36px)
Weight: 700 (Bold)
Color: White
Letter spacing: Normal
Line height: 1.2
```

### Heading 2
```
Create New Task
Font: System font
Size: 1.5rem (24px)
Weight: 600 (Semi-bold)
Color: White
```

### Body Text
```
This is regular body text used throughout
Font: System font
Size: 1rem (16px)
Weight: 400 (Normal)
Color: Light grey (#f5f5f5)
Line height: 1.5
```

### Small Text
```
Secondary text, labels, dates
Font: System font
Size: 0.875rem (14px)
Weight: 500 (Medium)
Color: Grey (#c0c0c0)
```

### Tiny Text
```
Timestamps, helpers
Font: System font
Size: 0.75rem (12px)
Weight: 400 (Normal)
Color: Dark grey (#808080)
```

---

## 🎨 Gradient Examples

### Background Gradients
```
Horizontal Gradient (Left to Right):
[Dark Grey] → [Darker Grey]

Vertical Gradient (Top to Bottom):
[Black] → [Dark Grey]

Diagonal Gradient (Top-left to Bottom-right):
[Dark Grey] → [Black]
```

### Text Gradient
```
[Light Grey] → [Medium Grey]
(Used for branding/emphasis)
Effect: bg-clip-text text-transparent
```

### Button Gradient
```
Horizontal:
[Dark Grey] → [Darker Grey]
On hover: [Medium Grey] → [Dark Grey]
Effect: Brightness increase
```

---

## 📐 Spacing Reference

### Padding Scale
```
p-1 = 4px
p-2 = 8px
p-3 = 12px
p-4 = 16px
p-6 = 24px
p-8 = 32px
p-12 = 48px
```

### Margin Scale
Same as padding scale

### Gap (in Flexbox/Grid)
```
gap-2 = 8px
gap-3 = 12px
gap-4 = 16px
gap-6 = 24px
gap-8 = 32px
```

### Border Radius
```
rounded-lg = 8px
rounded-xl = 12px
rounded-2xl = 16px
rounded-full = 50%
```

---

## 🔄 Transition Reference

### Standard Transitions
```
Duration: 300ms
Easing: ease-in-out
Property: all
```

### Fast Transitions
```
Duration: 150ms
Easing: ease-in-out
Property: all
```

### Slow Transitions (Animations)
```
Duration: 400-3000ms
Easing: varies
Timing: varies
```

---

## 🎬 Animation Timing Reference

| Animation | Duration | Delay | Easing |
|-----------|----------|-------|--------|
| fadeIn | 300ms | 0ms | ease-in-out |
| slideInUp | 400ms | 0ms | ease-out |
| slideInDown | 400ms | 0ms | ease-out |
| slideInLeft | 400ms | 0ms | ease-out |
| slideInRight | 400ms | 0ms | ease-out |
| scaleIn | 300ms | 0ms | ease-out |
| float | 3000ms | 0ms | ease-in-out ∞ |
| glow | 2000ms | 0ms | ease-in-out ∞ |
| pulse | 2000ms | 0ms | custom ∞ |
| shimmer | 2000ms | 0ms | linear ∞ |
| bounce | 1000ms | 0ms | ease-in-out ∞ |

---

## 🎨 Color Applications

### Text Colors
- Primary text: #f5f5f5
- Secondary text: #c0c0c0
- Muted text: #808080
- Success text: #10b981
- Error text: #ef4444
- Warning text: #f59e0b

### Background Colors
- Main: #0f0f0f
- Primary: #1a1a1a
- Secondary: #2a2a2a
- Cards: Gradients of above

### Border Colors
- Default: #333333
- Hover: #404040
- Focused: #c0c0c0
- Success: #10b981 (alpha 50%)
- Error: #ef4444 (alpha 50%)

### Shadow Colors
- Light: rgba(0,0,0,0.2)
- Medium: rgba(0,0,0,0.3)
- Dark: rgba(0,0,0,0.5)
- Glow: Color-specific (rgba)

---

## 📱 Responsive Sizes

### Font Sizes (Responsive)
```
Mobile:  16px base, 14px small
Tablet:  16px base, 14px small
Desktop: 16px base, 14px small
XL:      18px base, 16px small
```

### Padding (Responsive)
```
Mobile:  p-4 (smaller screens)
Tablet:  p-6 (medium screens)
Desktop: p-8 (larger screens)
```

### Container (Responsive)
```
Mobile:  full width (no max-width)
Tablet:  max-w-2xl (672px)
Desktop: max-w-7xl (1280px)
XL:      max-w-7xl + lg gap
```

---

## ✅ Visual QA Checklist

When reviewing the UI:
- [ ] Colors are consistent across pages
- [ ] Text is readable (contrast ≥ 4.5:1)
- [ ] Animations are smooth (60fps)
- [ ] Spacing is consistent
- [ ] Buttons are clickable (≥ 44px)
- [ ] Hover states visible
- [ ] Focus rings visible
- [ ] Responsive layout works
- [ ] No visual glitches
- [ ] Loading states clear

---

## 🎨 Design Tokens

### Core Tokens
```
Primary Color:      #0f0f0f
Accent Color:       #404040
Text Color:         #f5f5f5
Border Color:       #333333
Success Color:      #10b981
Error Color:        #ef4444
Warning Color:      #f59e0b
```

### Spacing Tokens
```
xs: 4px
sm: 8px
md: 16px (base)
lg: 24px
xl: 32px
2xl: 48px
```

### Timing Tokens
```
fast: 150ms
normal: 300ms
slow: 400ms
slower: 600ms
```

### Easing Tokens
```
ease-in: cubic-bezier(0.42, 0, 1, 1)
ease-out: cubic-bezier(0, 0, 0.58, 1)
ease-in-out: cubic-bezier(0.42, 0, 0.58, 1)
linear: linear
```

---

This visual guide helps you understand and maintain consistency across your redesigned UI!

**Happy designing!** 🎨
