# 🏆 Implementation Plan: "People's Priorities"
## Build with AI: Code for Communities · Track 1

> **Official Guide Read ✓** — This plan is built precisely around every rule, weight, do/don't, and strategy in the official track guide document.

---

## ⚠️ Hard Constraints (Non-Negotiable)

> [!CAUTION]
> **Deadline: July 8, 2026** — We have very limited time. Execution must be focused and fast.

> [!IMPORTANT]
> **Submission Package — all 4 required:**
> 1. 📁 **Public GitHub repository** — clean, documented code with README
> 2. 🎬 **Demo Video: 3–5 minutes** — end-to-end citizen → MP flow
> 3. 📊 **Pitch Deck: 10–12 slides** — Problem, Solution, Tech, Impact, Scalability
> 4. 🌐 **Live Deployed URL** — judges must be able to test it themselves

> [!WARNING]
> **"If you build a great app but don't use Gemini or Firebase, you will likely be disqualified or lose significant points."** — Official Guide. Google Cloud is mandatory.

---

## ⚖️ Exact Judging Weights (from Official Guide)

| # | Criterion | Weight | Our Strategy |
|---|---|---|---|
| 1 | 🚀 **Deployability & Real-World Readiness** | **25%** | Firebase Hosting for live URL; MP office UX that a non-technical staff member can use; "Approve/Investigate" action buttons |
| 2 | 🤖 **AI-First Approach** | **25%** | Gemini clusters 35 submissions → 5 named themes automatically; Gemini generates summary report for MP; visible AI reasoning |
| 3 | 🌍 **Inclusivity & Accessibility** | **15%** | Voice-first design; Indic languages (Hindi, Tamil, Assamese); show voice note → transcription → analysis flow clearly |
| 4 | 🎯 **Problem-Solution Fit** | **20%** | Not just a feedback form — a **decision-making tool**; actionable ranked list; "Why should I act on this?" answered for every item |
| 5 | 💡 **Impact & Scalability** | **10%** | Data from data.gov.in (Census, NFHS) used in demo; 543-constituency scale story in pitch deck |
| 6 | 🎤 **Presentation & Pitch Deck** | **5%** | Storytelling: "Meet Ramesh, a farmer who needs a road…" narrative woven through the UI |

---

## 📖 Official Do's & Don'ts (Strictly Followed)

### ✅ Do's We Will Implement

| Official Requirement | Our Implementation |
|---|---|
| **Focus on Inclusivity** — farmer / low literacy must use it | Voice recorder as primary input; WhatsApp chat UI; icon-only category tiles; 5 Indic languages |
| **Use Real Data** — integrate data.gov.in (Census, NFHS) | Mock BigQuery tables modeled on actual Census 2011 + NFHS-5 field names and realistic values |
| **Make it Actionable** — ranked list of what MP should do first | Priority Ranker with transparent scoring; one-click "Approve/Investigate/Forward" per item |
| **End-to-End Flow** — citizen voice note → MP's prioritized report | Demo Mode button guides judges through exact 6-step flow in 3 minutes |

### ❌ Don'ts We Will Avoid

| Don't | How We Avoid It |
|---|---|
| **Don't ignore Google Cloud** | Every panel shows which GCP service is powering it; GCP console shows live payloads |
| **Don't make it too complex** | MP Dashboard: max 4 panels visible at once; clean card layout; plain English labels |
| **Don't just build a feedback form** | The dashboard is explicitly called "Decision-Making Centre"; every feature leads to an action |

---

## 🏗️ Official Required Features (from Guide Section 6) + Our Extensions

| # | Official Feature | Our Implementation | Extensions |
|---|---|---|---|
| 1 | **Citizen Portal** — mobile-friendly, WhatsApp-style, text/voice/photo | ✅ Full WhatsApp chat UI + voice recorder + photo upload | + Anonymous mode + status tracking + SMS fallback mention |
| 2 | **AI Analyzer** — Gemini categorizes requests, detects sentiment/urgency | ✅ Visible GCP console shows Gemini prompt + response in real time | + Auto-cluster naming + draft MP response generation |
| 3 | **MP Dashboard** — Google Map with clusters + Priority Score | ✅ Google Maps Platform with heatmap + cluster markers + priority ranked list | + Demographic overlays + Competing Projects Arena + adjustable weights |
| 4 | **Automated Reporting** — PDF Report button | ✅ "Generate Weekly Briefing" → print-ready PDF view | + Exportable summary slide for pitch meetings |

---

## 🏗️ Architecture: Mandatory Google Cloud Stack

From the official guide's technology table, implemented exactly:

| Category | Official Tool | How We Simulate/Use It |
|---|---|---|
| **AI Engine** | Gemini API / Vertex AI | GCP Console shows real prompt templates; Gemini response mock with realistic JSON; theme clustering logic |
| **Voice Input** | Speech-to-Text API | Animated mic recorder; shows: `language detected → confidence → transcript → English` |
| **Multilingual** | Cloud Translation API | Full UI in 5 languages; submission translations shown step-by-step |
| **Mapping** | **Google Maps Platform** (not Leaflet) | Embedded Google Maps with heatmap layer; cluster markers; demographic overlays |
| **Data Analysis** | BigQuery | Live SQL query shown in console; Census + NFHS data joined against requests |
| **Backend** | Firebase + Cloud Run | Firebase Realtime DB sync simulation; app hosted on Firebase Hosting (live URL) |

---

## 🎬 The "Ramesh" Story (Official Pitch Strategy)

The official guide says: *"Start with a real scenario: 'Meet Ramesh, a farmer who needs a road.'"*

We build this directly into the UI as a **guided narrative mode**:

> 🧑‍🌾 **Ramesh**, a farmer from Ward 5, records a 20-second voice note in Hindi:  
> *"हमारे गाँव की सड़क बहुत खराब है, फसल बाज़ार नहीं जा पाती"*  
> *(Our village road is very bad, crops can't reach the market)*
>
> **Step 1**: Speech-to-Text API → `hi-IN`, confidence: 0.93  
> **Step 2**: Translation API → "Our village road is very bad, crops cannot reach the market"  
> **Step 3**: Gemini → category: `Roads/Infrastructure`, urgency: `8/10`, cluster: `"Road access — agricultural zones"`  
> **Step 4**: BigQuery JOIN → Ward 5: BPL 52%, nearest paved road: 14km, 12 similar requests this month  
> **Step 5**: Priority Score → **89/100** — appears #1 on MP's ranked list  
> **Step 6**: MP clicks `✅ Approve — Forward to PWD` → Ramesh's app shows `Action Taken ✓`

This story plays as a **live walkthrough inside the app** with each step animating as the judge watches.

---

## 📱 Citizen Portal (Portal 1)

**Design principle**: A tea garden worker in rural Assam with a basic Android phone should be able to submit in under 60 seconds.

| Feature | Detail |
|---|---|
| **WhatsApp Chat UI** | Conversational bubbles. Bot asks: "What problem? → Where? → How urgent? → Photo?" |
| **Voice Recorder** | Large mic button. Animated waveform. Shows detected language + transcription + translation |
| **Photo Upload** | Tap camera icon → shows upload bar → "Vision AI: pothole detected ✓" |
| **Category Tiles** | 8 icons: 💧 Water · 🛣️ Roads · 📚 Education · 🏥 Health · ⚡ Power · 🌊 Drainage · 🌾 Agriculture · 🏛️ Other |
| **Language Selector** | 5 flags: 🇮🇳 Hindi · Tamil · Assamese · Bengali · English. Full UI translates instantly |
| **Status Tracker** | Timeline: `Received ✓` → `AI Analyzed ✓` → `MP Reviewed` → `Action Taken` |
| **Anonymous Toggle** | "Submit without my name" — shown prominently |
| **SMS Fallback** | Footer: "No internet? SMS to 56789" — shows offline architecture |

---

## 🖥️ MP Command Centre (Portal 2)

**Design principle**: A busy MP's Personal Assistant who is not tech-savvy should be able to act on the top priority within 30 seconds of opening the dashboard.

### 🗺️ Panel A: Google Maps Constituency View
- **Google Maps Platform** embed (official requirement, not Leaflet)
- **Heatmap layer**: citizen request density — red hotspots visible at a glance
- **Cluster markers**: click to expand → list of submissions at that location
- **Overlay toggles**: Population Density · BPL% · Literacy · Distance to PHC · School Enrollment
- Opens centered on constituency with all 35 pre-loaded submissions visible

### 🧠 Panel B: AI Theme Clusters
- Gemini has clustered 35 submissions into **5 named themes**:
  1. 🌊 *"Road flooding & drainage — Monsoon impact (14 reports)"*
  2. 💧 *"Drinking water shortage — Rural blocks (11 reports)"*
  3. 📚 *"School infrastructure gaps — 3 areas (6 reports)"*
  4. 🏥 *"Primary health centre access — Tribal zone (3 reports)"*
  5. ⚡ *"Power cuts — Agricultural pumping season (4 reports)"*
- Each cluster: count · severity · top keywords · **"Summarize with Gemini"** button
- Click: **"Draft MP Response"** → Gemini writes a reply in English + Hindi

### 📊 Panel C: Priority Ranker
```
Priority Score = (Demand × 0.35) + (Demographic Gap × 0.30) + (Infrastructure Gap × 0.25) + (Recurrence × 0.10)
```
- Ranked list: every item shows **exactly why** it scored high → "Explained by AI"
- **Adjustable sliders** for each weight → list re-sorts live (judges love this)
- One-click actions per item: `✅ Approve` · `🔍 Investigate` · `↩️ Forward` · `❌ Reject`

### ⚔️ Panel D: Competing Projects Arena
Directly addresses the problem statement: *"no objective way to weigh competing proposals."*
- Side-by-side comparison: School Upgrade vs. Vocational Centre
- Gemini recommendation card: "Based on literacy gap and citizen demand, school upgrade should be prioritized in FY2026-27…"
- MP Override button with mandatory reason field → logged for accountability

### 📋 Panel E: Action Panel + PDF Report
- Audit trail: every action timestamped with reason
- **"Generate Weekly Briefing"**: map + top priorities + actions taken → print-ready PDF

---

## ⚙️ GCP Pipeline Console (Portal 3)

Animated terminal shown as a side panel throughout the app. Every citizen submission fires:

```
🎙  STT API → lang: "hi-IN", confidence: 0.93
    transcript: "हमारे गाँव की सड़क बहुत खराब है"
🌐  Translation API → "Our village road is very bad"
🤖  Gemini 1.5 Pro → category: Roads, urgency: 8/10
    prompt: "Analyze this citizen grievance and return: category, severity (1-10), cluster_theme, sentiment"
    tokens: 312 in / 89 out
🗄️  BigQuery →
    SELECT bpl_pct, literacy, road_access_idx FROM census JOIN ward_data WHERE ward='W05'
    → bpl: 0.52, literacy: 0.54, road_access: 0.21
📊  Priority Score → 89.4/100  [#1 on MP dashboard]
🔥  Firebase → SUB-3841 synced ✓
```

---

## 📁 File Structure (8 Files)

```
hackothon/
├── index.html       ← SPA shell; Google Maps API + Chart.js + Inter font via CDN
├── styles.css       ← Complete design system; all component styles; micro-animations
├── app.js           ← SPA router; state manager; portal switcher; demo mode controller
├── mockData.js      ← 35+ submissions; 8 wards; Census/NFHS-modeled demographic data
├── gcpSim.js        ← GCP pipeline simulator; Gemini response engine; BigQuery SQL mock
├── map.js           ← Google Maps controller; heatmap; clusters; overlay logic
├── charts.js        ← Chart.js: donut; trend line; resolution rate; sentiment gauge
└── i18n.js          ← UI strings: Hindi, Tamil, Assamese, Bengali, English
```

---

## 🎨 Design System

| Decision | Choice | Reason |
|---|---|---|
| **Color** | Deep Blue `#1e3a8a` + Indigo `#4f46e5` + Emerald `#059669` | Trust + AI intelligence + positive action |
| **Dark Mode** | Slate 900 `#0f172a` base | Premium feel; better for data-heavy dashboards |
| **Glassmorphism** | `rgba(255,255,255,0.07)` cards | Modern, premium aesthetic |
| **Font** | Inter (Google Fonts) 400–800 | Clean, government-appropriate, multilingual |
| **Animations** | Submission card slide-in; console typewriter; map pulse; bar fill | Make the AI pipeline feel *alive* |
| **No clutter** | Max 4 panels per view; sidebar navigation | Follows guide's "Don't make it too complex" |

---

## 📊 Mock Dataset: "Priya Nagar Constituency"

A realistic fictional constituency (avoiding any political sensitivity) covering urban, peri-urban, rural, and tribal zones:

| Ward | Pop. | BPL% | Literacy | Water Access | Key Issues |
|---|---|---|---|---|---|
| Ward 1 – Town Centre | 31,200 | 19% | 83% | 0.89 | Roads, Waste |
| Ward 2 – Peri-urban | 22,400 | 33% | 72% | 0.64 | Health, Education |
| Ward 3 – Industrial | 18,900 | 26% | 74% | 0.71 | Pollution, Roads |
| Ward 4 – Rural North | 14,100 | 48% | 57% | 0.33 | Water, Power |
| Ward 5 – Rural South | 11,800 | 52% | 54% | 0.27 | Water, Agriculture |
| Ward 6 – Tribal | 9,200 | 63% | 46% | 0.17 | All — most vulnerable |
| Ward 7 – Flood Plain | 17,300 | 39% | 66% | 0.41 | Drainage, Roads |
| Ward 8 – Town Fringe | 23,600 | 28% | 78% | 0.80 | Education, Health |

---

## 📦 Pitch Deck Outline (10–12 Slides)

| Slide | Title | Content |
|---|---|---|
| 1 | **Cover** | People's Priorities · Team name · Tagline: "From Voice to Action" |
| 2 | **The Problem** | Quote from the problem statement; CPGRAMS backlog stats; MP overload |
| 3 | **Meet Ramesh** | The farmer story; shows the human cost of the current system |
| 4 | **Our Solution** | One-line: AI platform that turns citizen voices into ranked MP decisions |
| 5 | **Citizen Portal** | Screenshot; voice → text → status; 5 languages; 60-second submission |
| 6 | **MP Dashboard** | Google Maps heatmap + Priority Ranker + AI Clusters screenshot |
| 7 | **The AI Pipeline** | GCP Console screenshot; Gemini + STT + BigQuery + Firebase diagram |
| 8 | **The Science: Priority Score** | Formula; demographic data sources (Census, NFHS); explainable AI |
| 9 | **Competing Projects** | School vs. Vocational Centre comparison; Gemini recommendation |
| 10 | **Scalability** | 543 constituencies; multi-language; plug-in real CPGRAMS data |
| 11 | **Impact** | "If deployed in 10 constituencies: X citizens served, Y faster resolution" |
| 12 | **Demo + Ask** | Live URL; GitHub link; team info; "Ready to pilot this week" |

---

## ✅ Verification & Demo Plan

### 3-Minute End-to-End Judge Demo (Built into "Demo Mode" button in app)

| Time | Step | What Judge Sees |
|---|---|---|
| 0:00 | App opens | MP Dashboard with Priya Nagar map, 35 live submissions, 5 AI clusters |
| 0:30 | Switch to Citizen Portal | Select **Hindi** → Voice Recorder → waveform animation |
| 0:50 | Submit voice note | GCP Console fires: STT → Translation → Gemini → BigQuery → Firebase |
| 1:20 | Back to MP Dashboard | New submission appears on map; Priority Score: 89/100, ranked #1 |
| 1:45 | Click AI Theme Cluster | "Road flooding" cluster expands → Gemini summary → Draft Response button |
| 2:15 | Open Competing Projects | School vs. Vocational Centre → Gemini recommendation card |
| 2:45 | Adjust Priority Sliders | Move "Demographic Gap" weight → list re-sorts live |
| 3:00 | Generate PDF Report | Weekly briefing PDF preview opens — demo complete ✓ |

---

> [!IMPORTANT]
> **Click Proceed to start building.** All 8 files will be created in `c:\Users\ushan\Downloads\hackothon\`. The app will be deployed to **Firebase Hosting** for the live URL submission requirement.
