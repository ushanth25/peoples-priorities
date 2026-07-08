# 🏆 People's Priorities

### Build with AI: Code for Communities (Track 1)
**Live Deployed Application**: [https://people-priorities-498a8.web.app](https://people-priorities-498a8.web.app)

---

## 📖 Overview & Core Concept
**People's Priorities** is a data-driven, AI-first decision-making platform designed for Members of Parliament (MPs) and constituency administrators. It bridges the gap between unstructured citizen feedback (letters, voice notes, local complaints) and actionable developmental plans by automatically prioritizing projects based on real demand and official demographic data.

### The Problem
Constituency leaders represent upwards of 1.5 million people and receive thousands of requests monthly. They lack a tool to consolidate these complaints, locate hotspots, and compare competing project proposals objectively.

### The Solution
A dual-portal system:
1. **Citizen Portal (Voice-First & Multilingual)**: Designed for low-literacy users to easily report grievances via voice or text in 5 Indic languages (English, Hindi, Tamil, Assamese, Bengali).
2. **MP Command Centre (Interactive Dashboard)**: Custom-styled Google Map showing grievance heatmaps and AI-grouped themes. It features a Priority Ranker that sorts grievances using a transparent multi-criteria formula.

---

## 🏗️ Technical Architecture & GCP Pipeline
The platform simulates an end-to-end serverless data pipeline leveraging the **Google Cloud Platform (GCP)** and **Firebase** stack:

```mermaid
graph TD
    A[Citizen Voice/Text Input] -->|STT API v2| B(Transcription & Language Detection)
    B -->|Translation API| C(English Translation)
    C -->|Vertex AI: Gemini 1.5 Pro| D(Category, Severity & Urgency Extraction)
    D -->|BigQuery JOIN| E(Census 2011 & NFHS-5 Demographic Gaps JOIN)
    E -->|Priority Engine| F(Multi-Criteria Score Calculation)
    F -->|Firebase Realtime DB| G[MP Command Centre Dashboard]
    G -->|PDF & Printing API| H[Weekly Briefing Report]
```

### 1. Audio Processing (Speech-to-Text v2)
* Converts raw citizen voice recordings into text. 
* Auto-detects regional dialects (`hi-IN`, `ta-IN`, `as-IN`, `bn-IN`) and computes confidence scores.

### 2. Language Inclusivity (Cloud Translation API)
* Translates the native script transcriptions into English to allow unified, language-independent classification in the next step.

### 3. AI Cognitive Analysis (Vertex AI / Gemini 1.5 Pro)
* Analyzes the translated grievance to:
  * Extract categories (Water, Roads, Education, Health, Electricity, Agriculture).
  * Rate complaint severity on a scale of 1–10.
  * Extract semantic tags (e.g., `water_quality`, `accident_risk`).
  * Classify urgency flags (`CRITICAL`, `HIGH`, `MEDIUM`, `LOW`).
* **Semantic Clustering**: Clusters raw reports into named, high-level themes (e.g., *"Drinking water shortage — Rural & Tribal Areas"*).
* **AI Draft Reply Generator**: Auto-generates template replies in native languages for constituency staff to forward to citizens.

### 4. Demographic Overlay & Contextualization (BigQuery)
* Coordinates from the grievance are matched against ward demographic datasets (Census 2011 + NFHS-5) in BigQuery to evaluate:
  * **Below Poverty Line (BPL) %** of the ward.
  * **Literacy Rate** of the ward.
  * **Infrastructure Gaps** (e.g., distance to nearest school/hospital).

### 5. Instant Sync (Firebase Realtime Database)
* Syncs all pipeline outputs to the MP's dashboard console instantly without requiring manual page refreshes.

---

## 🧮 Multi-Criteria Priority Score Formula
Grievances are ranked objectively using the following mathematical model to prevent political bias:

$$\text{Priority Score} = (\text{Demand} \times 0.35) + (\text{Demographic Gap} \times 0.30) + (\text{Infrastructure Gap} \times 0.25) + (\text{Recurrence} \times 0.10)$$

* **Demand (35%)**: AI-extracted severity (1–10) representing the urgency of the individual's voice.
* **Demographic Gap (30%)**: Ward poverty index based on BPL %.
* **Infrastructure Gap (25%)**: Remoteness index based on the distance to primary health centers or secondary schools.
* **Recurrence (10%)**: Frequency of similar complaints from the same block.

*Interactive Sliders on the MP Dashboard allow administrators to adjust these weight percentages live, causing the prioritized list to automatically re-sort.*

---

## 🚀 Key Features

* **Live Heatmaps & Overlays**: An embedded Google Maps view representing grievance hotspots combined with toggles for BPL density.
* **Competing Projects Arena**: Compares two active development plans side-by-side (e.g., school upgrade vs. vocational center), displaying beneficiaries, literacy gaps, cost utility, and a clear **Gemini Decision Recommendation**.
* **Automated Weekly Report**: Features a one-click PDF generation engine that compiles an official Weekly Planning Briefing outlining key statistics, top 5 grievances, active clusters, and actions taken.
* **Offline SMS Fallback**: Layout alerts showing an SMS fallback gateway (via Twilio/Cloud Functions) for users in areas without internet.

---

## 🛠️ How to Run Locally

### Prerequisites
* [Flutter SDK](https://docs.flutter.dev/get-started/install) installed.

### Setup Commands
1. Clone the repository and navigate to the project directory:
   ```bash
   cd peoples_priorities
   ```
2. Retrieve packages and dependencies:
   ```bash
   flutter pub get
   ```
3. Run the application on your preferred device (e.g., Chrome web browser):
   ```bash
   flutter run -d chrome
   ```
4. Build the production web bundle:
   ```bash
   flutter build web
   ```
