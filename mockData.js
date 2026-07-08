// mockData.js — Priya Nagar Constituency Mock Dataset
// Modeled on Census 2011 + NFHS-5 field names and realistic values

const CONSTITUENCY = {
  name: "Priya Nagar Constituency",
  mp: "Shri Arvind Mehta",
  state: "Madhya Pradesh",
  totalPopulation: 148500,
  totalWards: 8,
  center: [23.2599, 77.4126], // Bhopal region coordinates
};

const WARDS = [
  {
    id: "W01", name: "Town Centre", block: "Ward 1",
    lat: 23.2700, lng: 77.4050,
    population: 31200, bpl_pct: 0.19, literacy: 0.83,
    water_access: 0.89, road_access: 0.92, power_access: 0.95,
    nearest_phc_km: 1.2, nearest_school_km: 0.6, school_enrollment: 0.91,
    flood_risk: "low", key_issues: ["Roads", "Waste Management"],
    color: "#10b981"
  },
  {
    id: "W02", name: "Peri-Urban North", block: "Ward 2",
    lat: 23.2780, lng: 77.4200,
    population: 22400, bpl_pct: 0.33, literacy: 0.72,
    water_access: 0.64, road_access: 0.71, power_access: 0.88,
    nearest_phc_km: 4.1, nearest_school_km: 2.3, school_enrollment: 0.78,
    flood_risk: "low", key_issues: ["Health", "Education"],
    color: "#f59e0b"
  },
  {
    id: "W03", name: "Industrial Zone", block: "Ward 3",
    lat: 23.2620, lng: 77.4300,
    population: 18900, bpl_pct: 0.26, literacy: 0.74,
    water_access: 0.71, road_access: 0.68, power_access: 0.91,
    nearest_phc_km: 2.8, nearest_school_km: 1.8, school_enrollment: 0.74,
    flood_risk: "medium", key_issues: ["Pollution", "Roads"],
    color: "#f59e0b"
  },
  {
    id: "W04", name: "Rural North", block: "Ward 4",
    lat: 23.2900, lng: 77.3980,
    population: 14100, bpl_pct: 0.48, literacy: 0.57,
    water_access: 0.33, road_access: 0.44, power_access: 0.72,
    nearest_phc_km: 9.2, nearest_school_km: 5.4, school_enrollment: 0.63,
    flood_risk: "medium", key_issues: ["Water", "Power"],
    color: "#ef4444"
  },
  {
    id: "W05", name: "Rural South", block: "Ward 5",
    lat: 23.2400, lng: 77.3900,
    population: 11800, bpl_pct: 0.52, literacy: 0.54,
    water_access: 0.27, road_access: 0.38, power_access: 0.68,
    nearest_phc_km: 14.0, nearest_school_km: 8.4, school_enrollment: 0.58,
    flood_risk: "medium", key_issues: ["Water", "Agriculture"],
    color: "#ef4444"
  },
  {
    id: "W06", name: "Tribal Zone", block: "Ward 6",
    lat: 23.2500, lng: 77.3800,
    population: 9200, bpl_pct: 0.63, literacy: 0.46,
    water_access: 0.17, road_access: 0.22, power_access: 0.51,
    nearest_phc_km: 22.0, nearest_school_km: 14.0, school_enrollment: 0.49,
    flood_risk: "high", key_issues: ["All"],
    color: "#dc2626"
  },
  {
    id: "W07", name: "Flood Plains", block: "Ward 7",
    lat: 23.2550, lng: 77.4350,
    population: 17300, bpl_pct: 0.39, literacy: 0.66,
    water_access: 0.41, road_access: 0.47, power_access: 0.79,
    nearest_phc_km: 7.1, nearest_school_km: 3.9, school_enrollment: 0.69,
    flood_risk: "high", key_issues: ["Drainage", "Roads"],
    color: "#ef4444"
  },
  {
    id: "W08", name: "Town Fringe", block: "Ward 8",
    lat: 23.2680, lng: 77.4150,
    population: 23600, bpl_pct: 0.28, literacy: 0.78,
    water_access: 0.80, road_access: 0.83, power_access: 0.93,
    nearest_phc_km: 2.4, nearest_school_km: 1.1, school_enrollment: 0.86,
    flood_risk: "low", key_issues: ["Education", "Health"],
    color: "#10b981"
  }
];

const SUBMISSIONS = [
  // === WATER ISSUES ===
  {
    id: "SUB-001", ward_id: "W05", lat: 23.2420, lng: 77.3920,
    language: "hi", original_text: "हमारे गाँव में पीने का पानी नहीं है। कुआँ सूख गया है।",
    english_text: "There is no drinking water in our village. The well has dried up.",
    category: "Water", subcategory: "Drinking Water", severity: 9,
    sentiment: "negative", urgency: "critical",
    status: "approved", citizen: "Ramesh Yadav", date: "2026-06-28",
    photo: false, voice: true,
    cluster_id: "C02", priority_score: 91.4,
    mp_action: "Forward to Jal Jeevan Mission", mp_action_date: "2026-07-01"
  },
  {
    id: "SUB-002", ward_id: "W06", lat: 23.2510, lng: 77.3810,
    language: "hi", original_text: "पानी की पाइप टूटी है, तीन महीने से मरम्मत नहीं हुई",
    english_text: "The water pipe is broken, not repaired for three months",
    category: "Water", subcategory: "Pipeline Repair", severity: 8,
    sentiment: "negative", urgency: "high",
    status: "investigating", citizen: "Sunita Bai", date: "2026-07-01",
    photo: true, voice: false,
    cluster_id: "C02", priority_score: 88.2
  },
  {
    id: "SUB-003", ward_id: "W04", lat: 23.2910, lng: 77.3990,
    language: "en", original_text: "Hand pump not working for 2 weeks. Women walking 5km for water.",
    english_text: "Hand pump not working for 2 weeks. Women walking 5km for water.",
    category: "Water", subcategory: "Hand Pump", severity: 8,
    sentiment: "negative", urgency: "high",
    status: "pending", citizen: "Anonymous", date: "2026-07-02",
    photo: false, voice: false,
    cluster_id: "C02", priority_score: 85.7
  },
  {
    id: "SUB-004", ward_id: "W06", lat: 23.2490, lng: 77.3830,
    language: "ta", original_text: "குடிநீர் பிரச்சனை மிக மோசமாக உள்ளது",
    english_text: "The drinking water problem is very severe",
    category: "Water", subcategory: "Drinking Water", severity: 9,
    sentiment: "negative", urgency: "critical",
    status: "pending", citizen: "Meena K.", date: "2026-07-03",
    photo: true, voice: true,
    cluster_id: "C02", priority_score: 90.1
  },
  {
    id: "SUB-005", ward_id: "W05", lat: 23.2380, lng: 77.3950,
    language: "hi", original_text: "बारिश में पानी गंदा हो जाता है, बच्चे बीमार पड़ रहे हैं",
    english_text: "Water becomes contaminated during rain, children are falling sick",
    category: "Water", subcategory: "Water Quality", severity: 9,
    sentiment: "negative", urgency: "critical",
    status: "pending", citizen: "Geeta Devi", date: "2026-07-04",
    photo: false, voice: true,
    cluster_id: "C02", priority_score: 92.8
  },

  // === ROADS / DRAINAGE ===
  {
    id: "SUB-006", ward_id: "W07", lat: 23.2560, lng: 77.4360,
    language: "hi", original_text: "हमारे गाँव की सड़क बहुत खराब है, फसल बाज़ार नहीं जा पाती",
    english_text: "Our village road is very bad, crops cannot reach the market",
    category: "Roads", subcategory: "Village Road", severity: 8,
    sentiment: "negative", urgency: "high",
    status: "approved", citizen: "Ramesh Kumar", date: "2026-06-25",
    photo: false, voice: true,
    cluster_id: "C01", priority_score: 89.4,
    mp_action: "Forwarded to PWD for inspection", mp_action_date: "2026-06-30"
  },
  {
    id: "SUB-007", ward_id: "W07", lat: 23.2540, lng: 77.4380,
    language: "en", original_text: "Road completely flooded every monsoon. 3 families stranded last year.",
    english_text: "Road completely flooded every monsoon. 3 families stranded last year.",
    category: "Roads", subcategory: "Flood Damage", severity: 9,
    sentiment: "negative", urgency: "critical",
    status: "investigating", citizen: "Dharamraj Singh", date: "2026-06-27",
    photo: true, voice: false,
    cluster_id: "C01", priority_score: 87.3
  },
  {
    id: "SUB-008", ward_id: "W03", lat: 23.2630, lng: 77.4310,
    language: "hi", original_text: "नाले का पानी सड़क पर आ जाता है, बहुत दुर्गंध है",
    english_text: "Drain water overflows onto the road, very bad smell",
    category: "Roads", subcategory: "Drainage", severity: 7,
    sentiment: "negative", urgency: "medium",
    status: "pending", citizen: "Vijay Patel", date: "2026-07-01",
    photo: true, voice: false,
    cluster_id: "C01", priority_score: 72.1
  },
  {
    id: "SUB-009", ward_id: "W07", lat: 23.2570, lng: 77.4340,
    language: "bn", original_text: "রাস্তায় বড় গর্ত, দুর্ঘটনা হচ্ছে",
    english_text: "Large potholes on road, accidents are happening",
    category: "Roads", subcategory: "Potholes", severity: 7,
    sentiment: "negative", urgency: "high",
    status: "pending", citizen: "Rekha Das", date: "2026-07-03",
    photo: true, voice: false,
    cluster_id: "C01", priority_score: 74.5
  },
  {
    id: "SUB-010", ward_id: "W05", lat: 23.2390, lng: 77.3870,
    language: "hi", original_text: "खेत से बाज़ार जाने की सड़क नहीं है",
    english_text: "There is no road from the farm to the market",
    category: "Roads", subcategory: "Rural Connectivity", severity: 8,
    sentiment: "negative", urgency: "high",
    status: "pending", citizen: "Bhola Ram", date: "2026-07-04",
    photo: false, voice: true,
    cluster_id: "C01", priority_score: 81.6
  },

  // === EDUCATION ===
  {
    id: "SUB-011", ward_id: "W06", lat: 23.2520, lng: 77.3820,
    language: "hi", original_text: "स्कूल की छत टूटी है, बारिश में क्लास नहीं होती",
    english_text: "School roof is broken, classes don't happen in rain",
    category: "Education", subcategory: "School Infrastructure", severity: 8,
    sentiment: "negative", urgency: "high",
    status: "approved", citizen: "Savitri Devi", date: "2026-06-22",
    photo: true, voice: false,
    cluster_id: "C03", priority_score: 83.9,
    mp_action: "Budget approved for roof repair", mp_action_date: "2026-06-28"
  },
  {
    id: "SUB-012", ward_id: "W04", lat: 23.2890, lng: 77.3970,
    language: "en", original_text: "No secondary school within 10km. Children dropping out after Class 8.",
    english_text: "No secondary school within 10km. Children dropping out after Class 8.",
    category: "Education", subcategory: "School Access", severity: 9,
    sentiment: "negative", urgency: "high",
    status: "investigating", citizen: "Parent Group W4", date: "2026-06-29",
    photo: false, voice: false,
    cluster_id: "C03", priority_score: 86.7
  },
  {
    id: "SUB-013", ward_id: "W08", lat: 23.2700, lng: 77.4180,
    language: "hi", original_text: "सरकारी स्कूल में शिक्षक नहीं हैं, 3 महीने से पढ़ाई बंद",
    english_text: "No teachers in government school, studies stopped for 3 months",
    category: "Education", subcategory: "Teacher Shortage", severity: 8,
    sentiment: "negative", urgency: "high",
    status: "pending", citizen: "PTA Committee", date: "2026-07-02",
    photo: false, voice: false,
    cluster_id: "C03", priority_score: 79.2
  },

  // === HEALTH ===
  {
    id: "SUB-014", ward_id: "W06", lat: 23.2480, lng: 77.3790,
    language: "hi", original_text: "प्राथमिक स्वास्थ्य केंद्र 22 किमी दूर है, गर्भवती महिलाओं को बहुत तकलीफ",
    english_text: "Primary health centre is 22km away, pregnant women face great hardship",
    category: "Health", subcategory: "PHC Access", severity: 10,
    sentiment: "negative", urgency: "critical",
    status: "approved", citizen: "ASHA Worker Parvati", date: "2026-06-20",
    photo: false, voice: true,
    cluster_id: "C04", priority_score: 95.8,
    mp_action: "Mobile health van deployed", mp_action_date: "2026-06-26"
  },
  {
    id: "SUB-015", ward_id: "W02", lat: 23.2790, lng: 77.4210,
    language: "en", original_text: "PHC has no doctor for 3 months. Only a compounder available.",
    english_text: "PHC has no doctor for 3 months. Only a compounder available.",
    category: "Health", subcategory: "Doctor Shortage", severity: 9,
    sentiment: "negative", urgency: "critical",
    status: "investigating", citizen: "Dr. Sharma (Retired)", date: "2026-07-01",
    photo: false, voice: false,
    cluster_id: "C04", priority_score: 88.4
  },
  {
    id: "SUB-016", ward_id: "W04", lat: 23.2920, lng: 77.4010,
    language: "hi", original_text: "अस्पताल में दवाइयाँ नहीं हैं, खुद खरीदनी पड़ती हैं",
    english_text: "No medicines at hospital, have to buy them ourselves",
    category: "Health", subcategory: "Medicine Supply", severity: 8,
    sentiment: "negative", urgency: "high",
    status: "pending", citizen: "Mohan Lal", date: "2026-07-03",
    photo: false, voice: true,
    cluster_id: "C04", priority_score: 82.1
  },

  // === ELECTRICITY ===
  {
    id: "SUB-017", ward_id: "W06", lat: 23.2505, lng: 77.3845,
    language: "hi", original_text: "गाँव में बिजली 8-10 घंटे जाती है, सोलर पैनल चाहिए",
    english_text: "Village has 8-10 hour power cuts daily, need solar panels",
    category: "Electricity", subcategory: "Power Cuts", severity: 7,
    sentiment: "negative", urgency: "medium",
    status: "pending", citizen: "Gram Sabha W6", date: "2026-07-02",
    photo: false, voice: false,
    cluster_id: "C05", priority_score: 71.3
  },
  {
    id: "SUB-018", ward_id: "W04", lat: 23.2870, lng: 77.3960,
    language: "hi", original_text: "खेत में पंप चलाने के लिए बिजली नहीं, फसल सूख रही है",
    english_text: "No electricity to run pump in field, crops are drying",
    category: "Electricity", subcategory: "Agricultural Power", severity: 8,
    sentiment: "negative", urgency: "high",
    status: "pending", citizen: "Kisan Sangh W4", date: "2026-07-04",
    photo: false, voice: true,
    cluster_id: "C05", priority_score: 76.8
  },

  // === AGRICULTURE ===
  {
    id: "SUB-019", ward_id: "W05", lat: 23.2410, lng: 77.3940,
    language: "hi", original_text: "खाद बीज की कालाबाज़ारी हो रही है, MSP नहीं मिल रहा",
    english_text: "Black market for fertilizer and seeds, not getting MSP",
    category: "Agriculture", subcategory: "MSP / Market", severity: 7,
    sentiment: "negative", urgency: "medium",
    status: "investigating", citizen: "Kisan Group", date: "2026-06-30",
    photo: false, voice: false,
    cluster_id: "C01", priority_score: 68.4
  },
  {
    id: "SUB-020", ward_id: "W04", lat: 23.2850, lng: 77.4000,
    language: "hi", original_text: "सिंचाई नहर में पानी नहीं आ रहा, अधिकारी नहीं सुनते",
    english_text: "No water in irrigation canal, officials not listening",
    category: "Agriculture", subcategory: "Irrigation", severity: 8,
    sentiment: "negative", urgency: "high",
    status: "pending", citizen: "Irrigation Committee", date: "2026-07-03",
    photo: true, voice: false,
    cluster_id: "C01", priority_score: 79.3
  },

  // === WASTE MANAGEMENT ===
  {
    id: "SUB-021", ward_id: "W01", lat: 23.2710, lng: 77.4060,
    language: "en", original_text: "Garbage not collected for 2 weeks. Stray dogs causing issues.",
    english_text: "Garbage not collected for 2 weeks. Stray dogs causing issues.",
    category: "Waste", subcategory: "Garbage Collection", severity: 6,
    sentiment: "negative", urgency: "medium",
    status: "resolved", citizen: "RWA Block-A", date: "2026-06-18",
    photo: true, voice: false,
    cluster_id: "C01", priority_score: 55.2,
    mp_action: "Municipal team deployed", mp_action_date: "2026-06-22"
  },
  {
    id: "SUB-022", ward_id: "W03", lat: 23.2610, lng: 77.4290,
    language: "hi", original_text: "कारखाने का कचरा नदी में फेंका जा रहा है",
    english_text: "Factory waste being dumped in the river",
    category: "Waste", subcategory: "Industrial Pollution", severity: 9,
    sentiment: "negative", urgency: "critical",
    status: "investigating", citizen: "Paryavaran Seva Samiti", date: "2026-07-01",
    photo: true, voice: false,
    cluster_id: "C01", priority_score: 81.7
  },

  // === MORE MIXED ===
  {
    id: "SUB-023", ward_id: "W02", lat: 23.2760, lng: 77.4220,
    language: "bn", original_text: "আঙ্গনওয়াড়ি কেন্দ্র বন্ধ, বাচ্চারা পুষ্টি পাচ্ছে না",
    english_text: "Anganwadi centre closed, children not getting nutrition",
    category: "Health", subcategory: "Anganwadi", severity: 8,
    sentiment: "negative", urgency: "high",
    status: "pending", citizen: "Mothers Group W2", date: "2026-07-02",
    photo: false, voice: true,
    cluster_id: "C04", priority_score: 80.6
  },
  {
    id: "SUB-024", ward_id: "W08", lat: 23.2660, lng: 77.4160,
    language: "hi", original_text: "कॉलेज दूर है, लड़कियाँ पढ़ाई छोड़ रही हैं",
    english_text: "College is far, girls are dropping out of studies",
    category: "Education", subcategory: "Higher Education", severity: 7,
    sentiment: "negative", urgency: "medium",
    status: "pending", citizen: "Youth Forum W8", date: "2026-07-03",
    photo: false, voice: false,
    cluster_id: "C03", priority_score: 74.8
  },
  {
    id: "SUB-025", ward_id: "W06", lat: 23.2530, lng: 77.3860,
    language: "as", original_text: "আমাৰ গাঁৱত ৰাস্তা নাই, বৰষুণৰ সময়ত বোকাত বুৰ যায়",
    english_text: "Our village has no road, gets submerged in mud during rain",
    category: "Roads", subcategory: "Village Road", severity: 9,
    sentiment: "negative", urgency: "critical",
    status: "pending", citizen: "Tribal Village Committee", date: "2026-07-04",
    photo: true, voice: true,
    cluster_id: "C01", priority_score: 91.2
  },
  {
    id: "SUB-026", ward_id: "W07", lat: 23.2545, lng: 77.4370,
    language: "en", original_text: "Bridge over nala collapsed 6 months ago. Still not repaired.",
    english_text: "Bridge over nala collapsed 6 months ago. Still not repaired.",
    category: "Roads", subcategory: "Bridge", severity: 9,
    sentiment: "negative", urgency: "critical",
    status: "approved", citizen: "Village Panchayat W7", date: "2026-06-15",
    photo: true, voice: false,
    cluster_id: "C01", priority_score: 90.3,
    mp_action: "Emergency funds released", mp_action_date: "2026-06-25"
  },
  {
    id: "SUB-027", ward_id: "W03", lat: 23.2640, lng: 77.4320,
    language: "hi", original_text: "फैक्ट्री का धुआँ साँस लेने नहीं दे रहा, बच्चे बीमार",
    english_text: "Factory smoke not letting us breathe, children are sick",
    category: "Health", subcategory: "Air Pollution", severity: 8,
    sentiment: "negative", urgency: "high",
    status: "investigating", citizen: "Residents W3", date: "2026-07-02",
    photo: false, voice: true,
    cluster_id: "C04", priority_score: 78.9
  },
  {
    id: "SUB-028", ward_id: "W02", lat: 23.2770, lng: 77.4230,
    language: "ta", original_text: "குழந்தைகளுக்கு மிட் டே மீல் கிடைக்கவில்லை",
    english_text: "Children are not getting mid-day meals",
    category: "Education", subcategory: "Mid-Day Meal", severity: 7,
    sentiment: "negative", urgency: "high",
    status: "resolved", citizen: "School Committee W2", date: "2026-06-20",
    photo: false, voice: false,
    cluster_id: "C03", priority_score: 71.4,
    mp_action: "Scheme restored", mp_action_date: "2026-06-24"
  },
  {
    id: "SUB-029", ward_id: "W05", lat: 23.2430, lng: 77.3910,
    language: "hi", original_text: "बाढ़ में घर टूट गया, मुआवज़ा नहीं मिला",
    english_text: "House collapsed in flood, no compensation received",
    category: "Other", subcategory: "Disaster Relief", severity: 9,
    sentiment: "negative", urgency: "critical",
    status: "investigating", citizen: "Laxmi Bai", date: "2026-07-03",
    photo: true, voice: true,
    cluster_id: "C01", priority_score: 85.1
  },
  {
    id: "SUB-030", ward_id: "W01", lat: 23.2690, lng: 77.4070,
    language: "en", original_text: "Street lights not working for 1 month. Women feel unsafe at night.",
    english_text: "Street lights not working for 1 month. Women feel unsafe at night.",
    category: "Electricity", subcategory: "Street Lights", severity: 6,
    sentiment: "negative", urgency: "medium",
    status: "pending", citizen: "Women's Group W1", date: "2026-07-04",
    photo: false, voice: false,
    cluster_id: "C05", priority_score: 60.2
  },
  {
    id: "SUB-031", ward_id: "W04", lat: 23.2880, lng: 77.3985,
    language: "hi", original_text: "आदिवासी छात्रवृत्ति का पैसा नहीं आया, 2 साल से लंबित",
    english_text: "Tribal scholarship money not received, pending for 2 years",
    category: "Education", subcategory: "Scholarship", severity: 7,
    sentiment: "negative", urgency: "medium",
    status: "investigating", citizen: "Students Union W4", date: "2026-06-28",
    photo: false, voice: false,
    cluster_id: "C03", priority_score: 75.6
  },
  {
    id: "SUB-032", ward_id: "W06", lat: 23.2495, lng: 77.3795,
    language: "hi", original_text: "राशन कार्ड नहीं बना, परिवार भूखा सो रहा है",
    english_text: "Ration card not made, family going to sleep hungry",
    category: "Other", subcategory: "Food Security", severity: 10,
    sentiment: "negative", urgency: "critical",
    status: "approved", citizen: "Tribal Family", date: "2026-07-01",
    photo: false, voice: true,
    cluster_id: "C04", priority_score: 93.1,
    mp_action: "Emergency ration issued, card fast-tracked", mp_action_date: "2026-07-03"
  },
  {
    id: "SUB-033", ward_id: "W08", lat: 23.2720, lng: 77.4170,
    language: "en", original_text: "Request for vocational training centre for youth. Unemployment high.",
    english_text: "Request for vocational training centre for youth. Unemployment high.",
    category: "Education", subcategory: "Vocational Training", severity: 6,
    sentiment: "neutral", urgency: "medium",
    status: "pending", citizen: "Youth Council W8", date: "2026-07-02",
    photo: false, voice: false,
    cluster_id: "C03", priority_score: 61.3
  },
  {
    id: "SUB-034", ward_id: "W07", lat: 23.2558, lng: 77.4355,
    language: "hi", original_text: "मानसून से पहले नाला साफ कर दो, हर साल बाढ़ आती है",
    english_text: "Clean the drain before monsoon, flood comes every year",
    category: "Roads", subcategory: "Drainage", severity: 8,
    sentiment: "negative", urgency: "high",
    status: "pending", citizen: "Flood Victims W7", date: "2026-07-04",
    photo: false, voice: true,
    cluster_id: "C01", priority_score: 84.2
  },
  {
    id: "SUB-035", ward_id: "W02", lat: 23.2755, lng: 77.4195,
    language: "hi", original_text: "आशा कार्यकर्ता का मानदेय 6 महीने से नहीं आया",
    english_text: "ASHA worker honorarium not received for 6 months",
    category: "Health", subcategory: "ASHA Worker", severity: 7,
    sentiment: "negative", urgency: "high",
    status: "investigating", citizen: "ASHA Workers Association", date: "2026-06-30",
    photo: false, voice: false,
    cluster_id: "C04", priority_score: 72.9
  }
];

const CLUSTERS = [
  {
    id: "C01",
    name: "Road Access & Flood Drainage Crisis",
    icon: "🌊",
    color: "#ef4444",
    submission_ids: ["SUB-006","SUB-007","SUB-008","SUB-009","SUB-010","SUB-019","SUB-020","SUB-021","SUB-022","SUB-025","SUB-026","SUB-029","SUB-034"],
    count: 13,
    avg_severity: 8.1,
    avg_priority: 82.3,
    top_keywords: ["road", "flood", "bridge", "village", "market", "monsoon"],
    gemini_summary: "13 submissions highlight a critical infrastructure deficit across 5 wards, with Ward 7 (Flood Plains) at highest risk. A collapsed bridge has been unrepaired for 6 months, and seasonal flooding cuts off agricultural communities from markets. Immediate road repair and drainage work before monsoon season is strongly recommended.",
    gemini_response_draft: "Dear Residents of Ward 5 & 7,\n\nThank you for bringing the road and drainage issues to my attention. I have forwarded your concerns to the Public Works Department (PWD) and will personally follow up. Emergency funds have been approved for the collapsed bridge. I assure you of my full attention to this matter."
  },
  {
    id: "C02",
    name: "Drinking Water Shortage — Rural & Tribal Areas",
    icon: "💧",
    color: "#3b82f6",
    submission_ids: ["SUB-001","SUB-002","SUB-003","SUB-004","SUB-005"],
    count: 5,
    avg_severity: 8.6,
    avg_priority: 89.6,
    top_keywords: ["water", "drinking", "pipeline", "hand pump", "contamination", "children"],
    gemini_summary: "5 submissions from Wards 4, 5, and 6 report severe drinking water shortage, with water access indices as low as 0.17 in Ward 6 (Tribal Zone). A broken pipeline in Ward 6 has been unrepaired for 3 months. Children are reportedly falling sick from contaminated water. This cluster has the highest combined urgency score in the constituency — immediate intervention under Jal Jeevan Mission is critical.",
    gemini_response_draft: "Dear Citizens,\n\nSafe drinking water is a fundamental right. I have escalated your concerns to the District Collector and Jal Jeevan Mission officials on priority basis. Emergency repair of the pipeline in Ward 6 has been ordered. I will personally review progress in 72 hours."
  },
  {
    id: "C03",
    name: "Education Infrastructure Gaps",
    icon: "📚",
    color: "#8b5cf6",
    submission_ids: ["SUB-011","SUB-012","SUB-013","SUB-024","SUB-028","SUB-031","SUB-033"],
    count: 7,
    avg_severity: 7.7,
    avg_priority: 76.3,
    top_keywords: ["school", "teacher", "roof", "dropout", "scholarship", "girls", "distance"],
    gemini_summary: "7 submissions reveal a systemic education crisis: broken school roofs in Ward 6, no secondary school within 10km of Ward 4 causing dropouts, teacher shortages in Ward 8, pending tribal scholarships in Ward 4, and lack of higher education access causing girls to drop out in Ward 8. A targeted education plan combining infrastructure repair, teacher recruitment, and a girls' scholarship drive is recommended.",
    gemini_response_draft: "Dear Parents and Students,\n\nEducation is my highest priority. I have asked the District Education Officer to address teacher shortages in Ward 8 immediately. Roof repair funds for Ward 6 school have been approved. I am personally writing to the Scholarship Office to clear the 2-year backlog."
  },
  {
    id: "C04",
    name: "Health Services Access — PHC & Nutrition",
    icon: "🏥",
    color: "#10b981",
    submission_ids: ["SUB-014","SUB-015","SUB-016","SUB-023","SUB-027","SUB-032","SUB-035"],
    count: 7,
    avg_severity: 8.4,
    avg_priority: 83.8,
    top_keywords: ["PHC", "doctor", "medicine", "pregnant", "nutrition", "ASHA", "anganwadi"],
    gemini_summary: "7 submissions point to a healthcare access crisis, most acutely in Ward 6 (Tribal Zone) where the nearest PHC is 22km away. Pregnant women face life-threatening risk. The Anganwadi in Ward 2 is closed, depriving children of nutrition. ASHA workers in Ward 2 haven't been paid in 6 months, impacting last-mile health delivery. A mobile health van has already been deployed to Ward 6 — this must be sustained and expanded.",
    gemini_response_draft: "Dear Residents,\n\nHealthcare access in remote areas is a critical priority. The mobile health van serving Ward 6 will continue its weekly schedule. I have raised the issue of doctor shortage at Ward 2 PHC with the Chief Medical Officer. ASHA worker honorariums have been escalated to the State Health Department for immediate disbursement."
  },
  {
    id: "C05",
    name: "Electricity & Power Cuts",
    icon: "⚡",
    color: "#f59e0b",
    submission_ids: ["SUB-017","SUB-018","SUB-030"],
    count: 3,
    avg_severity: 7.0,
    avg_priority: 69.4,
    top_keywords: ["electricity", "power cut", "solar", "pump", "street light", "crops"],
    gemini_summary: "3 submissions highlight power unreliability in Wards 4, 6, and 1. In Ward 4, power cuts are affecting agricultural irrigation pumps during critical growing season. Ward 6 experiences 8-10 hour daily outages. Street lights in Ward 1 have been non-functional for a month, raising safety concerns for women. Recommend expediting solar panel installation in rural wards under PM Surya Ghar scheme.",
    gemini_response_draft: "Dear Citizens,\n\nI have taken up the power cut issues with the State Electricity Board on priority. Street lights in Ward 1 will be repaired within the week. I am pursuing solar panel installation for Wards 4 and 6 under the PM Surya Ghar Scheme to provide reliable power independent of the grid."
  }
];

const COMPETING_PROPOSALS = [
  {
    id: "PROP-A",
    title: "Upgrade Dergaon Government School",
    subtitle: "Classes 6–10 Infrastructure + Lab",
    category: "Education",
    icon: "🏫",
    ward: "W06",
    citizen_demand: 6,
    citizen_requests: ["SUB-011"],
    students_affected: 840,
    avg_travel_km: 8.4,
    literacy_gap: 0.37,
    bpl_pct: 0.63,
    est_cost_lakhs: 42,
    beneficiaries: 840,
    cost_per_beneficiary: 5000,
    infrastructure_gap_score: 0.81,
    demographic_urgency: 0.74,
    ai_score: 74,
    ai_recommendation_rank: 1,
    annual_impact: "840 students get safe learning environment; dropout rate projected to fall 22%",
    fy_recommendation: "FY 2026-27"
  },
  {
    id: "PROP-B",
    title: "New Vocational Training Centre",
    subtitle: "Skills for Youth (18–30)",
    category: "Education",
    icon: "🛠️",
    ward: "W08",
    citizen_demand: 2,
    citizen_requests: ["SUB-033"],
    students_affected: 1200,
    avg_travel_km: 6.1,
    literacy_gap: 0.22,
    bpl_pct: 0.28,
    est_cost_lakhs: 65,
    beneficiaries: 1200,
    cost_per_beneficiary: 5417,
    infrastructure_gap_score: 0.44,
    demographic_urgency: 0.41,
    ai_score: 61,
    ai_recommendation_rank: 2,
    annual_impact: "1,200 youth gain vocational skills; projected 38% employment uplift",
    fy_recommendation: "FY 2027-28 (with state partnership to reduce cost)"
  }
];

const PROPOSAL_GEMINI_VERDICT = {
  recommendation: "Prioritize School Upgrade (Proposal A) in FY 2026-27",
  confidence: 82,
  reasoning: "Based on citizen demand data, infrastructure gap scores, and demographic urgency, the school upgrade in Ward 6 addresses a more immediate and life-impacting deficit. With a literacy rate of only 46% and the nearest school 14km away, the children of Ward 6 are the most educationally vulnerable in the constituency. The cost-per-beneficiary is lower (₹5,000 vs ₹5,417), and citizen submissions directly flag safety concerns (broken roof). The vocational centre serves Ward 8 which already has 78% literacy and relatively better access. Recommend vocational centre as a Phase 2 initiative in FY 2027-28, ideally with a state government co-funding partnership to reduce cost.",
  data_sources: ["Census 2011 — Literacy Rate by Ward", "NFHS-5 — School Enrollment Data", "Citizen Submissions C03", "PWD Infrastructure Assessment (simulated)", "BigQuery: constituency_census JOIN ward_data"]
};

const TREND_DATA = {
  labels: ["Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul"],
  submissions: [4, 6, 5, 8, 11, 18, 35],
  resolved: [3, 5, 4, 6, 8, 12, 8]
};

const CATEGORY_BREAKDOWN = {
  labels: ["Water", "Roads", "Education", "Health", "Electricity", "Agriculture", "Waste", "Other"],
  values: [5, 8, 7, 7, 3, 2, 2, 1],
  colors: ["#3b82f6","#f59e0b","#8b5cf6","#10b981","#eab308","#84cc16","#6b7280","#94a3b8"]
};

const RESOLUTION_BY_WARD = {
  labels: ["W1", "W2", "W3", "W4", "W5", "W6", "W7", "W8"],
  resolved: [2, 1, 0, 1, 0, 3, 2, 1],
  total: [3, 5, 3, 5, 5, 7, 5, 4]
};
