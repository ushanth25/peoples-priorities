---
name: People's Priorities
colors:
  surface: '#0f131f'
  surface-dim: '#0f131f'
  surface-bright: '#353946'
  surface-container-lowest: '#0a0e1a'
  surface-container-low: '#171b28'
  surface-container: '#1b1f2c'
  surface-container-high: '#262a37'
  surface-container-highest: '#313442'
  on-surface: '#dfe2f3'
  on-surface-variant: '#c7c4d7'
  inverse-surface: '#dfe2f3'
  inverse-on-surface: '#2c303d'
  outline: '#908fa0'
  outline-variant: '#464554'
  surface-tint: '#c0c1ff'
  primary: '#c0c1ff'
  on-primary: '#1000a9'
  primary-container: '#8083ff'
  on-primary-container: '#0d0096'
  inverse-primary: '#494bd6'
  secondary: '#4edea3'
  on-secondary: '#003824'
  secondary-container: '#00a572'
  on-secondary-container: '#00311f'
  tertiary: '#ffb783'
  on-tertiary: '#4f2500'
  tertiary-container: '#d97721'
  on-tertiary-container: '#452000'
  error: '#ffb4ab'
  on-error: '#690005'
  error-container: '#93000a'
  on-error-container: '#ffdad6'
  primary-fixed: '#e1e0ff'
  primary-fixed-dim: '#c0c1ff'
  on-primary-fixed: '#07006c'
  on-primary-fixed-variant: '#2f2ebe'
  secondary-fixed: '#6ffbbe'
  secondary-fixed-dim: '#4edea3'
  on-secondary-fixed: '#002113'
  on-secondary-fixed-variant: '#005236'
  tertiary-fixed: '#ffdcc5'
  tertiary-fixed-dim: '#ffb783'
  on-tertiary-fixed: '#301400'
  on-tertiary-fixed-variant: '#703700'
  background: '#0f131f'
  on-background: '#dfe2f3'
  surface-variant: '#313442'
typography:
  display:
    fontFamily: Inter
    fontSize: 48px
    fontWeight: '700'
    lineHeight: '1.1'
    letterSpacing: -0.02em
  headline-lg:
    fontFamily: Inter
    fontSize: 32px
    fontWeight: '600'
    lineHeight: '1.2'
  headline-lg-mobile:
    fontFamily: Inter
    fontSize: 24px
    fontWeight: '600'
    lineHeight: '1.2'
  headline-md:
    fontFamily: Inter
    fontSize: 24px
    fontWeight: '600'
    lineHeight: '1.3'
  body-lg:
    fontFamily: Inter
    fontSize: 18px
    fontWeight: '400'
    lineHeight: '1.6'
  body-md:
    fontFamily: Inter
    fontSize: 16px
    fontWeight: '400'
    lineHeight: '1.6'
  label-md:
    fontFamily: Inter
    fontSize: 14px
    fontWeight: '500'
    lineHeight: '1.4'
    letterSpacing: 0.01em
  label-sm:
    fontFamily: Inter
    fontSize: 12px
    fontWeight: '600'
    lineHeight: '1.2'
rounded:
  sm: 0.25rem
  DEFAULT: 0.5rem
  md: 0.75rem
  lg: 1rem
  xl: 1.5rem
  full: 9999px
spacing:
  container-max: 1280px
  gutter: 24px
  margin-desktop: 64px
  margin-mobile: 20px
  grid-gap: 16px
  stack-sm: 8px
  stack-md: 16px
  stack-lg: 32px
---

## Brand & Style
The brand personality for this design system is authoritative yet accessible, designed to bridge the gap between high-level government administration and everyday citizen needs. It prioritizes trust, efficiency, and modern digital governance through a sophisticated **Glassmorphic** aesthetic. 

The design narrative focuses on "Depth through Transparency," utilizing a deep, professional color palette to evoke a sense of security and stability. By employing frosted-glass surfaces and subtle light-leak borders, the UI feels layered and multidimensional rather than flat and institutional. The emotional response should be one of empowerment—citizens should feel that their grievances are being handled by a modern, high-tech, and responsive entity.

## Colors
The color palette is anchored by a deep navy foundation (#0A0E1A) to ensure maximum contrast for a dark-mode first experience. 

- **Indigo (#6366F1)**: Used for primary actions, active states, and brand identifiers. It represents the "Priority" and urgency of the citizen's voice.
- **Emerald (#10B981)**: Reserved for "Resolved" statuses, success messages, and positive progression indicators.
- **Surface Strategy**: Instead of solid grays, the system uses semi-transparent layers. Backgrounds are pure navy, while interactive containers use a low-opacity white tint with a high backdrop-blur (20px-30px) to create the glass effect.
- **Text Hierarchy**: Pure white is used exclusively for headings and primary labels to ensure AAA accessibility. Slate (#94A3B8) is used for descriptions, hints, and metadata.

## Typography
The system utilizes **Inter** exclusively to ensure a systematic, utilitarian, and highly legible experience across all languages and screen densities. 

- **Weight Strategy**: Use Semibold (600) and Bold (700) for headlines to establish a clear hierarchy against the glass backgrounds. Use Medium (500) for labels to maintain legibility at smaller sizes.
- **Leading**: Generous line height (1.6x) is applied to body text to prevent "text-heavy" fatigue, common in government portals.
- **Contrast**: Maintain high contrast ratios by ensuring subtext doesn't drop below the Slate (#94A3B8) value, especially on translucent surfaces.

## Layout & Spacing
The layout follows a **fluid grid** model with a maximum container width to ensure legibility on ultra-wide monitors.

- **Grid System**: Use a 12-column grid for desktop. Categories and grievance types are presented in a **2x4 grid** (8 items) on tablet/desktop, reflowing to a 1x8 list on mobile.
- **Vertical Rhythm**: A base-8 spacing system is used. Stack elements with 32px gaps for distinct sections and 16px for related content within cards.
- **Adaptive Rules**: Margins compress significantly on mobile (20px) to maximize the "real estate" for touch targets and chat bubbles.

## Elevation & Depth
Depth in this design system is achieved through **Glassmorphism** and tonal layering rather than traditional drop shadows.

- **Glass Surfaces**: Use `backdrop-filter: blur(24px)` on all card elements. The background of the cards should be a 4% white tint.
- **Light Borders**: Instead of shadows, use a 1px solid border with a linear gradient (top-left to bottom-right). The gradient should go from `rgba(255,255,255,0.15)` to `rgba(255,255,255,0.02)`. This creates a "rim light" effect that defines the edge of the element against the dark background.
- **Z-Axis**: Hovering over a card should increase the background opacity to 8% and slightly brighten the border, simulating the element moving closer to the user.

## Shapes
The shape language is consistently high-radius to create a friendly and modern feel.

- **Cards & Sections**: Use a `rounded-2xl` (1rem / 16px) radius as the standard for all main containers and category blocks.
- **Interactive Elements**: Buttons and input fields should follow the `rounded-lg` standard.
- **Chat Bubbles**: Use a mixed radius—top, left, and right at 16px, with the bottom-left/right (depending on sender) at 4px to create the "tail" effect typical of messaging apps.

## Components
Consistent implementation of components is critical for the "People's Priorities" experience:

- **Language Selector Pills**: High-contrast pills with a subtle Indigo border when active. Use `label-sm` typography for clear selection.
- **Grievance Cards (2x4 Grid)**: Large touch targets featuring a centered icon in Indigo and a `headline-md` title. Use the glassmorphic style for the background.
- **WhatsApp-Style Chat Bubbles**: 
    - *User Bubbles*: Indigo background with white text, aligned to the right.
    - *System/Admin Bubbles*: Glassmorphic background with a subtle Slate border, aligned to the left.
- **Action Buttons**: Primary buttons use a solid Indigo fill. Secondary buttons use an "Outline Glass" style—transparent background with a white glass border.
- **Input Fields**: Dark backgrounds (#0E1424) with a 1px Slate border that glows Indigo on focus.
- **Status Badges**: Small, capsule-shaped indicators. Emerald for "Resolved," Indigo for "In Progress," and a muted Slate for "Pending."