# Agromind Frontend - Next.js Web Application

> **The Next-Generation, AI-Powered Interface for Modern Agriculture and Aquaculture.**

> [!TIP] > **🚀 Deployed Production URL**: [https://agromind.ufuq-tech.com](https://agromind.ufuq-tech.com)  
> The frontend application is deployed via Docker inside the `agromind-frontend` container, reverse-proxied by Nginx on port 3003. All API calls are routed via local proxy aliases (`/backend/core`, `/backend/ai`, `/backend/llm`) on the same host to completely eliminate CORS concerns.

---

## 📑 Comprehensive Table of Contents

1. [Overview & Vision](#1-overview--vision)
2. [Key Architectural Decisions](#2-key-architectural-decisions)
3. [Tech Stack Deep Dive](#3-tech-stack-deep-dive)
4. [Complete Folder & File Structure](#4-complete-folder--file-structure)
5. [Core Features & Capabilities](#5-core-features--capabilities)
6. [Prerequisites & Environment Setup](#6-prerequisites--environment-setup)
7. [Installation & Getting Started](#7-installation--getting-started)
8. [Development Workflow & Commands](#8-development-workflow--commands)
9. [UI/UX Design System](#9-uiux-design-system)
10. [Routing & Layouts (App Router)](#10-routing--layouts-app-router)
11. [Authentication & Authorization Flow](#11-authentication--authorization-flow)
12. [State Management & Data Fetching](#12-state-management--data-fetching)
13. [Integration with AI & Core APIs](#13-integration-with-ai--core-apis)
14. [Animations & Micro-Interactions](#14-animations--micro-interactions)
15. [Security Considerations](#15-security-considerations)
16. [Performance Optimization](#16-performance-optimization)
17. [Testing Methodology](#17-testing-methodology)
18. [Deployment Architecture](#18-deployment-architecture)
19. [Troubleshooting & FAQ](#19-troubleshooting--faq)
20. [License & Copyright](#20-license--copyright)

---

## 1. Overview & Vision

The **Agromind Frontend** is a cutting-edge web application built to serve as the highly interactive, visually compelling, and performant user interface for the Agromind ecosystem. Designed heavily around the needs of modern farmers, agronomists, and system administrators, this application seamlessly merges complex data analytics, AI-driven diagnostics, and expansive farm management into an accessible dashboard.

By leveraging **Next.js 16**, the platform achieves near-instantaneous page loads, highly optimized asset delivery, and robust SEO handling. The interface is meticulously crafted to be highly responsive across desktops, tablets, and mobile web viewports.

---

## 2. Key Architectural Decisions

To ensure long-term stability and modern developer experience, the following architectural paradigms were strictly adhered to:

### React Server Components (RSC) First

With the adoption of Next.js 16 and React 19, the default rendering method is strictly server-side. Components are aggressively marked as Server Components to reduce the JavaScript bundle sent to the client. The `"use client"` directive is utilized exclusively at the edges of the component tree (e.g., interactive forms, animated modals, stateful hooks).

### App Router Architecture

We use the `src/app` directory for routing. This provides nested layouts, sophisticated loading states (via `loading.tsx`), parallel routing, and granular error handling (`error.tsx`), allowing partial progressive rendering without refreshing the entire browser window.

### AI-Driven Component Fluidity

The frontend incorporates dynamic UI components capable of rendering Markdown streams, dynamic charts, and multimodal chat elements derived directly from the Agromind LLM API responses.

---

## 3. Tech Stack Deep Dive

Our dependency matrix reflects the latest standards in the React ecosystem:

#### Framework & Language

- **Next.js 16.2+**: The overarching React framework powering SSR/SSG.
- **React 19.2+**: The UI library, utilizing the new React Compiler pipeline (`babel-plugin-react-compiler`) for automatic memoization and optimization.
- **TypeScript 5+**: Ensuring uncompromising type safety and eliminating runtime type errors.

#### Styling & Design System

- **Tailwind CSS v4**: Utility-first CSS architecture for rapid, zero-bloat styling. Tailwind v4 introduces a revolutionary posture with PostCSS integrations.
- **Shadcn UI & Radix Primitives**: Unstyled, accessible components providing the foundation for Selects, Dialogs, Tooltips, and Dropdowns seamlessly integrated with Tailwind.
- **Framer Motion 12**: Industrial-grade animation library handling layout transitions, spring physics, and declarative exit/enter animations.
- **Lucide React**: Crisp, modern UI iconography.

#### Data Fetching & State

- **Axios**: Configured with interceptors to inject JWTs cleanly and handle auto-retries or token rotations across the Microservices suite.

#### Build Tools & Linting

- **ESLint 9 / Prettier**: Rigid code formatting and rule enforcement.
- **TurboPack**: Accelerated local development environment (`next dev --turbo`).

---

## 4. Complete Folder & File Structure

The workspace follows a feature-first, strict taxonomic hierarchy.

```text
frontend/
├── .eslintrc.json              # Linting configurations
├── components.json             # Shadcn configuration registry
├── next.config.ts              # Next.js build runtime configs and image domain allowances
├── package.json                # Project dependencies and script commands
├── postcss.config.mjs          # Tailwind v4 standard PostCSS pipe
├── tailwind.config.ts          # Theme tokens, branded colors, safe-list utilities
├── tsconfig.json               # Strict architectural rules for TypeScript
├── public/                     # Static graphical assets (Avifs, WebPs, SVGs, Favicons)
│   ├── agromind-bg-*.avif      # Highly optimized contextual backgrounds
│   └── icons/                  # PWA and manifest icons
└── src/
    ├── app/                    # Next.js App Router root
    │   ├── (auth)/             # Grouped route purely for Login and Registration
    │   │   ├── login/          # /login (Pages, layouts, forms)
    │   │   └── signup/         # /signup
    │   ├── chat/               # Conversational LLM interface route
    │   ├── dashboard/          # Primary user portal (Charts, widgets, overview)
    │   ├── models/             # Routes providing interfaces to specific deep-learning models
    │   │   ├── agriculture/    # Crop detection, Yield prediction interfaces
    │   │   ├── aquaculture/    # Fishery diagnostics interfaces
    │   │   ├── energy/         # Solar forecasting dashboards
    │   │   └── weather/        # Meteorological alerts screen
    │   ├── globals.css         # Foundational CSS injects
    │   └── layout.tsx          # The highest-order Root Layout wrapping <html> and <body>
    ├── components/             # Reusable UI elements
    │   ├── ui/                 # Atomic Shadcn components (Button, Input, Dialog, etc.)
    │   ├── shared/             # Global composite components (Sidebar, TopNav, NavHero)
    │   └── forms/              # Validated form layers using React Hook Form typically
    ├── hooks/                  # Custom React Hooks (e.g., useAuth, useMediaQuery, useWebSocket)
    ├── lib/                    # Core utilities and business constants
    │   ├── types/              # Comprehensive TypeScript interfaces for APIs and props
    │   ├── utils/              # Helper functions (cn for tailwind-merge, formatting dates)
    │   ├── validation/         # Zod schemas matching Backend Core API requirements
    │   ├── data/               # Static mock data or constants/enums
    │   └── proxy.ts            # Pre-configured Axios instances routing to Microservices
    └── styles/                 # Additional modular styles (if not using Tailwind inherently)
```

---

## 5. Core Features & Capabilities

- **Secure JWT Implementation**: The frontend reliably encrypts and stores tokens securely, utilizing interceptors to manage sessions seamlessly.
- **Multimodal Upload System**: Users can upload, crop, and preview high-resolution images of crops or fish for the AI endpoints to process reliably. Drag-and-drop zones are implemented robustly.
- **Bi-directional Live Chat**: The `/chat` interface communicates with the LLM API, supporting markdown rendering, tabular data layout generation, and syntax highlighting directly inside the chat bubbles.
- **Data Visualization**: Complex farm data, energy consumption trends, and weather risk probabilities are rendered into highly legible, interactive charts entirely on the client side.
- **Responsive Navigation**: A collapsing animated sidebar mechanism (`SidebarShell.tsx`) designed specifically for desktop density, transitioning to touch-friendly bottom/hamburger menus on mobile.
- **Dark/Light Theming Protocol**: Deep integration with Tailwind's `dark:` variants mapping correctly to system preferences and user override toggles.

---

## 6. Prerequisites & Environment Setup

Ensure your local development rig has the requisite baseline installed before attempting execution.

- **Node.js**: Minimum `v20.x.x` (LTS). It's strongly backed by NVM (Node Version Manager).
- **Package Manager**: `npm` comes built-in, but `pnpm` or `yarn` is supported via core node packagers.
- **Browser**: A modern Chromium-based browser or Firefox for testing bleeding-edge CSS attributes.
- **System Memory**: Next.js development server requires at least 1-2GB of free RAM during compilation cycles.

### Environment Schema (`.env.local`)

A root-level `.env.local` file must be explicitly configured to dictate API targets.

```env
# .env.local
NEXT_PUBLIC_CORE_API_URL=http://localhost:5000/api
NEXT_PUBLIC_AI_API_URL=http://localhost:5005/api
NEXT_PUBLIC_LLM_API_URL=http://localhost:5010/api

NEXT_PUBLIC_APP_URL=http://localhost:3000
NEXT_PUBLIC_ENVIRONMENT=development
```

---

## 7. Installation & Getting Started

1. **Clone & Traverse**:

   ```bash
   cd frontend
   ```

2. **Scaffold Packages**:

   ```bash
   npm install --legacy-peer-deps
   # or
   pnpm install
   ```

3. **Instantiate the Development Server**:
   ```bash
   npm run dev
   ```
   Access the local harness spanning at `http://localhost:3000`.

---

## 8. Development Workflow & Commands

The `package.json` maps sophisticated commands aiding rapid iteration:

| Command             | Action               | Explanation                                                                 |
| :------------------ | :------------------- | :-------------------------------------------------------------------------- |
| `npm run dev`       | Start Server         | Mounts the standard Next.js local watch server with HMR.                    |
| `npm run dev:turbo` | Start Server (Turbo) | Leverages Turbopack for near-instant cold starts and faster HMR.            |
| `npm run build`     | Compile Production   | Triggers the Vercel/Next build pipeline generating the `.next` bundle.      |
| `npm run start`     | Production Server    | Executes the optimized bundle. Must strictly run _after_ `build`.           |
| `npm run lint`      | Static Analysis      | Executes ESLint against the `.ts/.tsx` directory hunting for malformations. |
| `npm run format`    | Code Formatting      | Forces Prettier formatting overwrites on all compatible extensions.         |

---

## 9. UI/UX Design System

### Philosophy

The UI follows a philosophy of "Data-dense but Breathable." The agriculture tech sphere often creates overly cluttered dashboards. Agromind spaces data out using standardized Tailwind layout utility blocks (`gap-6`, `p-6`, `rounded-xl`).

### Integration of Shadcn/UI

Rather than importing a massive opaque component library (like MUI or AntDesign), we adopt the Shadcn paradigm.

- Components (e.g., `Button.tsx`, `Dialog.tsx`) are physically injected into `src/components/ui/` as customizable source code.
- They utilize Radix primitives underneath, guaranteeing WAI-ARIA standard keyboard navigation and screen-reader accessibility.
- Styling hooks use `clsx` and `tailwind-merge` to allow dynamic class appending without CSS cascade clashes.

### Color Tokens (Tailwind)

The `tailwind.config.ts` exposes custom color blocks:

- **Primary/Agromind Green**: Used for dominant actions.
- **Destructive/Critical**: Mapped to AI disease alerts or system failures.
- **Muted/Slate**: Employed deeply for borders, subtle backgrounds to elevate layered Z-index cards.

---

## 10. Routing & Layouts (App Router)

Inside `src/app`, we lean heavily into Next.js layouts.

- **Route Groups**: Folders wrapped in parentheses (e.g., `(auth)`) do not influence the URL path. Therefore, `src/app/(auth)/login/page.tsx` resolves to `/login`.
- **Nested Layouts**: The `dashboard/layout.tsx` enforces the sticky sidebar and Top-nav. Navigating anywhere deep into `/dashboard/.../` prevents the layout from destroying and re-rendering, maintaining state logic.
- **Metadata**: SEO and Head metrics are strictly exported using the `export const metadata: Metadata` standard in Next 16 instead of legacy `<Head>` tags.

---

## 11. Authentication & Authorization Flow

The frontend does not communicate directly to AI engines for secure operations unauthenticated.

1. User logs in at `/login`.
2. Core API returns an HTTP-Only Secure cookie or JWT.
3. The JWT is intercepted by the global `proxy.ts` Axios instance.
4. If a `401 Unauthorized` occurs across any fetch, the interceptor elegantly handles redirection to the `/login` facade, scrubbing local contexts.
5. RBAC (Role Based Access Control) logic handles hiding Admin-only routes from standard standard farmers.

---

## 12. State Management & Data Fetching

### Context vs Server Component Data Passing

- For vast arrays of data required on load (e.g., fetching a farmer's yield layout), the data is fetched directly inside the Server Component (asynchronously `await fetch()`) bypassing standard React lifecycles.
- For interactive transient UI States (e.g., Modal Open/Close, Active Tab, Chat Streams), standard `useState` or `useReducer` via Client Components are enforced.

### Validation

Data passed down to components or up through forms is strictly typed utilizing exported interfaces found within `src/lib/types/`. When sending massive forms, `Zod` validations intercept inputs prior to Axios triggering.

---

## 13. Integration with AI & Core APIs

Because the backend is split into 3 core Microservices (Core, AI, LLM), a multiplexed data approach is standard:

- **`client.ts` System**:
  `client.ts` (inside `src/lib/api/`) dynamically resolves and handles Axios configured request pipelines:
  - In development, it uses the local default Core API `http://localhost:5000` (which acts as proxy gateway to AI and LLM APIs).
  - In production, it routes to `https://agromind.ufuq-tech.com/backend/core`.

**Image Upload Convention**:
Models requiring computer vision (e.g., `Crop Disease Detection`) utilize standard HTTP `FormData` constructors inside client functions to securely pipe the binary blob straight to the AI server.

---

## 14. Animations & Micro-Interactions

User delight is critical. **Framer Motion** encapsulates core transitions.

- **Page Transitions**: Route shifts trigger subtle `AnimatePresence` fades mitigating harsh flickers.
- **Widget Mounting**: Dashboard widgets orchestrate a `staggerChildren` entrance, cascading onto the screen chronologically.
- **AI Processing States**: Heavily stylized skeletal loaders and animated pulse rings manifest while awaiting complex neural network classifications on the backend.

---

## 15. Security Considerations

- **XSS Prevention**: Leveraging React, Cross-Site Scripting is functionally neutered due to string auto-escaping.
- **Content-Security-Policy (CSP)**: Headers mapped in `next.config.ts` rigidly deny inline external scripts.
- **Image Domain Whitelisting**: External imaging (profile avatars) are explicitly bound inside Next configuration to prevent malicious remote media hooks.
- **Reverse Proxy Safety**: No sensitive secrets or private API keys (`OPENAI_API_KEY`, etc.) are exposed on the frontend. Everything is funneled through the proxy layer in the backend.

---

## 16. Performance Optimization

- **Next/Image**: All graphical assets inside `public/` are handled by the `<Image>` tag, leveraging auto-resizing, `webp/avif` compression tracking, and lazy-loading strictly outside the viewport.
- **React Compiler (v19)**: The traditional `useMemo` and `useCallback` hooks are largely omitted. The newly integrated Babel compiler dynamically memoizes JSX returns avoiding unnecessary re-renders computationally.
- **Tree Shaking**: Deep imports from colossal libraries (`lucide-react`) are automatically tree-shaken by Webpack ensuring minimal KB footprints on mobile networks.
- **Font Optimization**: Google Fonts are hosted statically and injected dynamically via `next/font`, nullifying Layout Shifts (CLS constraints).

---

## 17. Testing Methodology

_While specific test files might be scoped sequentially, the framework enforces:_

- Type validation checks uniformly across the suite during the build.
- Preventative ESLint boundaries rejecting the `any` type aggressively across complex Model data sets to prevent cascading failures.

---

## 18. Deployment Architecture (Production Deployed)

The frontend is deployed in production using containerized architecture:

1. **Docker Container**: A Dockerfile builds the Next.js production server, running inside the `agromind-frontend` container mapped to host port `3003`.
2. **Nginx Reverse Proxy**: Host-level Nginx captures web requests at `agromind.ufuq-tech.com` (port 443 with SSL) and forwards them to port `3003` internally.
3. **Environment Setup**: Built with `NEXT_PUBLIC_API_URL=https://agromind.ufuq-tech.com/backend/core`, which routes API requests through Nginx proxy maps to bypass CORS policies.

For the full VPS and networking configurations, refer to the **[DEPLOYMENT.md](../DEPLOYMENT.md)** playbook.

---

## 19. Troubleshooting & FAQ

- **Symptom: White Screen / Hydration Error**
  _Cause_: Usually indicates a timestamp mismatch or browser-extension injecting HTML causing the Server HTML and Client HTML to collide. Verify `suppressHydrationWarning` is strategically placed if using third-party browser-modifying elements.
- **Symptom: Axios Network Errors globally**
  _Cause_: Check CORS policies natively within the Core API or AI API endpoints. The Backend `appsettings` must overtly whitelist the Next.js `localhost:3000` port.

- **Symptom: Tailwind Classes Not Applying**
  _Cause_: Ensure the file extension/path is explicitly outlined inside the `content` array mapped in `tailwind.config.ts`, or verify Tailwind v4 PostCSS mappings aren't failing aggressively.

---

## 20. License & Copyright

**Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University**

Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb

This intellectual property is strictly protected. Unauthorized use, distribution, scaling, or commercial reproduction is explicitly prohibited without absolute written consent.
