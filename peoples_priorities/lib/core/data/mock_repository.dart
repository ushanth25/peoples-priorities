// lib/core/data/mock_repository.dart
import '../models/models.dart';

class MockRepository {
  // === WARDS ===
  static const List<Ward> wards = [
    Ward(id:'W01', name:'Town Centre', block:'Ward 1', lat:23.2700, lng:77.4050,
      population:31200, bplPct:0.19, literacy:0.83, waterAccess:0.89, roadAccess:0.92,
      powerAccess:0.95, nearestPhcKm:1.2, nearestSchoolKm:0.6, schoolEnrollment:0.91,
      floodRisk:'low', keyIssues:['Roads','Waste Management']),
    Ward(id:'W02', name:'Peri-Urban North', block:'Ward 2', lat:23.2780, lng:77.4200,
      population:22400, bplPct:0.33, literacy:0.72, waterAccess:0.64, roadAccess:0.71,
      powerAccess:0.88, nearestPhcKm:4.1, nearestSchoolKm:2.3, schoolEnrollment:0.78,
      floodRisk:'low', keyIssues:['Health','Education']),
    Ward(id:'W03', name:'Industrial Zone', block:'Ward 3', lat:23.2620, lng:77.4300,
      population:18900, bplPct:0.26, literacy:0.74, waterAccess:0.71, roadAccess:0.68,
      powerAccess:0.91, nearestPhcKm:2.8, nearestSchoolKm:1.8, schoolEnrollment:0.74,
      floodRisk:'medium', keyIssues:['Pollution','Roads']),
    Ward(id:'W04', name:'Rural North', block:'Ward 4', lat:23.2900, lng:77.3980,
      population:14100, bplPct:0.48, literacy:0.57, waterAccess:0.33, roadAccess:0.44,
      powerAccess:0.72, nearestPhcKm:9.2, nearestSchoolKm:5.4, schoolEnrollment:0.63,
      floodRisk:'medium', keyIssues:['Water','Power']),
    Ward(id:'W05', name:'Rural South', block:'Ward 5', lat:23.2400, lng:77.3900,
      population:11800, bplPct:0.52, literacy:0.54, waterAccess:0.27, roadAccess:0.38,
      powerAccess:0.68, nearestPhcKm:14.0, nearestSchoolKm:8.4, schoolEnrollment:0.58,
      floodRisk:'medium', keyIssues:['Water','Agriculture']),
    Ward(id:'W06', name:'Tribal Zone', block:'Ward 6', lat:23.2500, lng:77.3800,
      population:9200, bplPct:0.63, literacy:0.46, waterAccess:0.17, roadAccess:0.22,
      powerAccess:0.51, nearestPhcKm:22.0, nearestSchoolKm:14.0, schoolEnrollment:0.49,
      floodRisk:'high', keyIssues:['All']),
    Ward(id:'W07', name:'Flood Plains', block:'Ward 7', lat:23.2550, lng:77.4350,
      population:17300, bplPct:0.39, literacy:0.66, waterAccess:0.41, roadAccess:0.47,
      powerAccess:0.79, nearestPhcKm:7.1, nearestSchoolKm:3.9, schoolEnrollment:0.69,
      floodRisk:'high', keyIssues:['Drainage','Roads']),
    Ward(id:'W08', name:'Town Fringe', block:'Ward 8', lat:23.2680, lng:77.4150,
      population:23600, bplPct:0.28, literacy:0.78, waterAccess:0.80, roadAccess:0.83,
      powerAccess:0.93, nearestPhcKm:2.4, nearestSchoolKm:1.1, schoolEnrollment:0.86,
      floodRisk:'low', keyIssues:['Education','Health']),
  ];

  // === CLUSTERS ===
  static const List<Cluster> clusters = [
    Cluster(
      id:'C01', name:'Road Access & Flood Drainage', icon:'🌊',
      count:13, avgSeverity:8.1, avgPriority:82.3,
      topKeywords:['road','flood','bridge','village','market','monsoon'],
      submissionIds:['SUB-006','SUB-007','SUB-008','SUB-009','SUB-010','SUB-019','SUB-020','SUB-021','SUB-022','SUB-025','SUB-026','SUB-029','SUB-034'],
      geminiSummary:'13 submissions highlight a critical infrastructure deficit across 5 wards, with Ward 7 (Flood Plains) at highest risk. A collapsed bridge has been unrepaired for 6 months, cutting off agricultural communities from markets. Immediate road repair and pre-monsoon drainage work is strongly recommended.',
      geminiResponseDraft:'Dear Residents,\n\nThank you for bringing these road and drainage issues to my attention. I have forwarded your concerns to the Public Works Department (PWD) and will personally follow up. Emergency funds have been approved for the collapsed bridge. I assure you of my full attention.',
    ),
    Cluster(
      id:'C02', name:'Drinking Water Shortage', icon:'💧',
      count:5, avgSeverity:8.6, avgPriority:89.6,
      topKeywords:['water','drinking','pipeline','hand pump','contamination','children'],
      submissionIds:['SUB-001','SUB-002','SUB-003','SUB-004','SUB-005'],
      geminiSummary:'5 submissions from Wards 4, 5, and 6 report severe drinking water shortage. Water access indices are as low as 0.17 in Ward 6. A broken pipeline has been unrepaired for 3 months. Children are reportedly falling sick from contaminated water. Immediate Jal Jeevan Mission intervention is critical.',
      geminiResponseDraft:'Dear Citizens,\n\nSafe drinking water is a fundamental right. I have escalated your concerns to the District Collector and Jal Jeevan Mission officials on priority basis. Emergency repair of the pipeline in Ward 6 has been ordered. I will personally review progress within 72 hours.',
    ),
    Cluster(
      id:'C03', name:'Education Infrastructure Gaps', icon:'📚',
      count:7, avgSeverity:7.7, avgPriority:76.3,
      topKeywords:['school','teacher','roof','dropout','scholarship','girls','distance'],
      submissionIds:['SUB-011','SUB-012','SUB-013','SUB-024','SUB-028','SUB-031','SUB-033'],
      geminiSummary:'7 submissions reveal a systemic education crisis: broken school roofs in Ward 6, no secondary school within 10km of Ward 4, teacher shortages in Ward 8, and girls dropping out due to lack of college access. A targeted education plan combining infrastructure repair and teacher recruitment is recommended.',
      geminiResponseDraft:'Dear Parents and Students,\n\nEducation is my highest priority. I have asked the District Education Officer to address teacher shortages immediately. Roof repair funds for Ward 6 school have been approved. I am personally writing to the Scholarship Office to clear the 2-year backlog.',
    ),
    Cluster(
      id:'C04', name:'Health Services & PHC Access', icon:'🏥',
      count:7, avgSeverity:8.4, avgPriority:83.8,
      topKeywords:['PHC','doctor','medicine','pregnant','nutrition','ASHA','anganwadi'],
      submissionIds:['SUB-014','SUB-015','SUB-016','SUB-023','SUB-027','SUB-032','SUB-035'],
      geminiSummary:'7 submissions point to a healthcare crisis, most acutely in Ward 6 where the nearest PHC is 22km away — pregnant women face life-threatening risk. The Anganwadi in Ward 2 is closed. ASHA workers unpaid for 6 months, impacting last-mile health delivery. Mobile health van already deployed; must be sustained.',
      geminiResponseDraft:'Dear Residents,\n\nHealthcare access in remote areas is a critical priority. The mobile health van serving Ward 6 will continue weekly. I have raised the doctor shortage at Ward 2 PHC with the CMO. ASHA worker honorariums have been escalated to the State Health Department.',
    ),
    Cluster(
      id:'C05', name:'Electricity & Power Cuts', icon:'⚡',
      count:3, avgSeverity:7.0, avgPriority:69.4,
      topKeywords:['electricity','power cut','solar','pump','street light','crops'],
      submissionIds:['SUB-017','SUB-018','SUB-030'],
      geminiSummary:'3 submissions highlight power unreliability in Wards 4, 6, and 1. In Ward 4, power cuts are affecting agricultural irrigation during critical growing season. Ward 6 experiences 8-10 hour daily outages. Recommend solar panel installation under PM Surya Ghar scheme as a sustainable fix.',
      geminiResponseDraft:'Dear Citizens,\n\nI have taken up the power cut issues with the State Electricity Board on priority. Street lights in Ward 1 will be repaired this week. I am pursuing solar panel installation for Wards 4 and 6 under the PM Surya Ghar Scheme.',
    ),
  ];

  // === PROPOSALS ===
  static const List<Proposal> proposals = [
    Proposal(
      id:'PROP-A', title:'Upgrade Dergaon Govt. School',
      subtitle:'Classes 6–10 Infrastructure + Science Lab',
      category:'Education', icon:'🏫', wardId:'W06',
      citizenDemand:6, studentsAffected:840, avgTravelKm:8.4,
      literacyGap:0.37, bplPct:0.63, estCostLakhs:42,
      beneficiaries:840, costPerBeneficiary:5000,
      infrastructureGapScore:0.81, demographicUrgency:0.74,
      aiScore:74, aiRank:1,
      annualImpact:'840 students get safe learning; dropout rate projected to fall 22%',
      fyRecommendation:'FY 2026-27',
    ),
    Proposal(
      id:'PROP-B', title:'New Vocational Training Centre',
      subtitle:'Skills for Youth aged 18–30',
      category:'Education', icon:'🛠️', wardId:'W08',
      citizenDemand:2, studentsAffected:1200, avgTravelKm:6.1,
      literacyGap:0.22, bplPct:0.28, estCostLakhs:65,
      beneficiaries:1200, costPerBeneficiary:5417,
      infrastructureGapScore:0.44, demographicUrgency:0.41,
      aiScore:61, aiRank:2,
      annualImpact:'1,200 youth gain vocational skills; 38% employment uplift projected',
      fyRecommendation:'FY 2027-28 (with state co-funding)',
    ),
  ];

  // === SUBMISSIONS (abridged key ones) ===
  static List<Submission> get submissions => [
    Submission(
      id:'SUB-001', wardId:'W05', lat:23.2420, lng:77.3920,
      language:'hi', citizen:'Ramesh Yadav',
      originalText:'हमारे गाँव में पीने का पानी नहीं है। कुआँ सूख गया है।',
      englishText:'There is no drinking water in our village. The well has dried up.',
      category:'Water', subcategory:'Drinking Water', severity:9,
      sentiment:'negative', urgency:SubmissionUrgency.critical,
      status:SubmissionStatus.actionTaken, date:DateTime(2026,6,28),
      hasPhoto:false, hasVoice:true, clusterId:'C02', priorityScore:91.4,
      mpAction:'Forwarded to Jal Jeevan Mission', mpActionDate:DateTime(2026,7,1),
    ),
    Submission(
      id:'SUB-006', wardId:'W07', lat:23.2560, lng:77.4360,
      language:'hi', citizen:'Ramesh Kumar',
      originalText:'हमारे गाँव की सड़क बहुत खराब है, फसल बाज़ार नहीं जा पाती',
      englishText:'Our village road is very bad, crops cannot reach the market.',
      category:'Roads', subcategory:'Village Road', severity:8,
      sentiment:'negative', urgency:SubmissionUrgency.high,
      status:SubmissionStatus.actionTaken, date:DateTime(2026,6,25),
      hasPhoto:false, hasVoice:true, clusterId:'C01', priorityScore:89.4,
      mpAction:'Forwarded to PWD for inspection', mpActionDate:DateTime(2026,6,30),
    ),
    Submission(
      id:'SUB-014', wardId:'W06', lat:23.2480, lng:77.3790,
      language:'hi', citizen:'ASHA Worker Parvati',
      originalText:'प्राथमिक स्वास्थ्य केंद्र 22 किमी दूर है, गर्भवती महिलाओं को बहुत तकलीफ',
      englishText:'Primary health centre is 22km away, pregnant women face great hardship.',
      category:'Health', subcategory:'PHC Access', severity:10,
      sentiment:'negative', urgency:SubmissionUrgency.critical,
      status:SubmissionStatus.actionTaken, date:DateTime(2026,6,20),
      hasPhoto:false, hasVoice:true, clusterId:'C04', priorityScore:95.8,
      mpAction:'Mobile health van deployed', mpActionDate:DateTime(2026,6,26),
    ),
    Submission(
      id:'SUB-011', wardId:'W06', lat:23.2520, lng:77.3820,
      language:'hi', citizen:'Savitri Devi',
      originalText:'स्कूल की छत टूटी है, बारिश में क्लास नहीं होती',
      englishText:'School roof is broken, classes do not happen in rain.',
      category:'Education', subcategory:'School Infrastructure', severity:8,
      sentiment:'negative', urgency:SubmissionUrgency.high,
      status:SubmissionStatus.actionTaken, date:DateTime(2026,6,22),
      hasPhoto:true, hasVoice:false, clusterId:'C03', priorityScore:83.9,
      mpAction:'Budget approved for roof repair', mpActionDate:DateTime(2026,6,28),
    ),
    Submission(
      id:'SUB-005', wardId:'W05', lat:23.2380, lng:77.3950,
      language:'hi', citizen:'Geeta Devi',
      originalText:'बारिश में पानी गंदा हो जाता है, बच्चे बीमार पड़ रहे हैं',
      englishText:'Water becomes contaminated during rain, children are falling sick.',
      category:'Water', subcategory:'Water Quality', severity:9,
      sentiment:'negative', urgency:SubmissionUrgency.critical,
      status:SubmissionStatus.submitted, date:DateTime(2026,7,4),
      hasPhoto:false, hasVoice:true, clusterId:'C02', priorityScore:92.8,
    ),
    Submission(
      id:'SUB-025', wardId:'W06', lat:23.2530, lng:77.3860,
      language:'as', citizen:'Tribal Village Committee',
      originalText:'আমাৰ গাঁৱত ৰাস্তা নাই, বৰষুণৰ সময়ত বোকাত বুৰ যায়',
      englishText:'Our village has no road, gets submerged in mud during rain.',
      category:'Roads', subcategory:'Village Road', severity:9,
      sentiment:'negative', urgency:SubmissionUrgency.critical,
      status:SubmissionStatus.submitted, date:DateTime(2026,7,4),
      hasPhoto:true, hasVoice:true, clusterId:'C01', priorityScore:91.2,
    ),
    Submission(
      id:'SUB-032', wardId:'W06', lat:23.2495, lng:77.3795,
      language:'hi', citizen:'Tribal Family',
      originalText:'राशन कार्ड नहीं बना, परिवार भूखा सो रहा है',
      englishText:'Ration card not made, family going to sleep hungry.',
      category:'Other', subcategory:'Food Security', severity:10,
      sentiment:'negative', urgency:SubmissionUrgency.critical,
      status:SubmissionStatus.actionTaken, date:DateTime(2026,7,1),
      hasPhoto:false, hasVoice:true, clusterId:'C04', priorityScore:93.1,
      mpAction:'Emergency ration issued, card fast-tracked', mpActionDate:DateTime(2026,7,3),
    ),
    Submission(
      id:'SUB-022', wardId:'W03', lat:23.2610, lng:77.4290,
      language:'hi', citizen:'Paryavaran Seva Samiti',
      originalText:'कारखाने का कचरा नदी में फेंका जा रहा है',
      englishText:'Factory waste is being dumped in the river.',
      category:'Waste', subcategory:'Industrial Pollution', severity:9,
      sentiment:'negative', urgency:SubmissionUrgency.critical,
      status:SubmissionStatus.underReview, date:DateTime(2026,7,1),
      hasPhoto:true, hasVoice:false, clusterId:'C01', priorityScore:81.7,
    ),
    Submission(
      id:'SUB-015', wardId:'W02', lat:23.2790, lng:77.4210,
      language:'en', citizen:'Dr. Sharma (Retired)',
      originalText:'PHC has no doctor for 3 months. Only a compounder available.',
      englishText:'PHC has no doctor for 3 months. Only a compounder available.',
      category:'Health', subcategory:'Doctor Shortage', severity:9,
      sentiment:'negative', urgency:SubmissionUrgency.critical,
      status:SubmissionStatus.underReview, date:DateTime(2026,7,1),
      hasPhoto:false, hasVoice:false, clusterId:'C04', priorityScore:88.4,
    ),
    Submission(
      id:'SUB-026', wardId:'W07', lat:23.2545, lng:77.4370,
      language:'en', citizen:'Village Panchayat W7',
      originalText:'Bridge over nala collapsed 6 months ago. Still not repaired.',
      englishText:'Bridge over nala collapsed 6 months ago. Still not repaired.',
      category:'Roads', subcategory:'Bridge', severity:9,
      sentiment:'negative', urgency:SubmissionUrgency.critical,
      status:SubmissionStatus.actionTaken, date:DateTime(2026,6,15),
      hasPhoto:true, hasVoice:false, clusterId:'C01', priorityScore:90.3,
      mpAction:'Emergency funds released', mpActionDate:DateTime(2026,6,25),
    ),
  ];

  // Summary stats
  static int get totalSubmissions => 35;
  static int get totalClusters => clusters.length;
  static int get totalActionsThisWeek => 8;
  static double get topPriorityScore => 95.8;
  static int get resolvedCount => 5;
  static int get pendingCount => 18;
  static int get investigatingCount => 7;

  static Ward wardById(String id) => wards.firstWhere((w) => w.id == id);
  static Cluster clusterById(String id) => clusters.firstWhere((c) => c.id == id);
}
