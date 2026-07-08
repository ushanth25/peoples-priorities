// lib/core/services/i18n_service.dart
// Internationalisation for 5 languages: English, Hindi, Tamil, Assamese, Bengali

class I18n {
  static const Map<String, Map<String, String>> _strings = {
    'en': {
      // App shell
      'app_name': 'People\'s Priorities',
      'constituency': 'Priya Nagar Constituency',
      'tagline': 'Your voice. Your priorities.',
      
      // Nav
      'nav_citizen': 'Citizen Portal',
      'nav_dashboard': 'MP Dashboard',
      'nav_gcp': 'GCP Console',
      
      // Citizen portal
      'speak_issue': 'Speak your issue',
      'tap_to_record': 'Tap the mic to record a voice note',
      'or_choose_category': 'Or choose a category',
      'type_message': 'Type your message...',
      'submit': 'Submit',
      'my_submissions': 'My Submissions',
      'anonymous_mode': 'Submit anonymously',
      'language_select': 'Select language',
      'photo_upload': 'Add photo',
      'listening': 'Listening...',
      'processing': 'AI is analyzing...',
      'sms_fallback': 'No internet? SMS to 56789',
      
      // Categories
      'cat_water': 'Water',
      'cat_roads': 'Roads',
      'cat_education': 'Education',
      'cat_health': 'Health',
      'cat_electricity': 'Electricity',
      'cat_drainage': 'Drainage',
      'cat_agriculture': 'Agriculture',
      'cat_other': 'Other',
      
      // Status
      'status_submitted': 'Submitted',
      'status_ai_processed': 'AI Analyzed',
      'status_under_review': 'Under Review',
      'status_action_taken': 'Action Taken',
      'status_resolved': 'Resolved ✓',
      
      // Dashboard
      'total_submissions': 'Total Submissions',
      'ai_clusters': 'AI Clusters',
      'actions_taken': 'Actions Taken',
      'top_priority': 'Top Priority Score',
      'priority_ranker': 'Priority Ranker',
      'theme_clusters': 'AI Theme Clusters',
      'constituency_map': 'Constituency Map',
      'competing_projects': 'Competing Projects',
      'analytics': 'Analytics',
      'actions': 'Actions',
      'generate_report': 'Generate Weekly Report',
      'demo_mode': 'Demo Mode',
      
      // Priority
      'priority_score': 'Priority Score',
      'demand_weight': 'Citizen Demand',
      'demographic_weight': 'Demographic Gap',
      'infrastructure_weight': 'Infrastructure Gap',
      'recurrence_weight': 'Recurrence',
      
      // Actions
      'action_approve': 'Approve',
      'action_investigate': 'Investigate',
      'action_forward': 'Forward',
      'action_reject': 'Reject',
      'mp_action': 'MP Action',
      
      // GCP Console
      'gcp_console': 'GCP Pipeline Console',
      'powered_by': 'Powered by Google Cloud',
      'clear_logs': 'Clear',
      'run_demo': 'Run Demo Pipeline',
    },
    
    'hi': {
      'app_name': 'जनता की प्राथमिकताएं',
      'constituency': 'प्रिया नगर निर्वाचन क्षेत्र',
      'tagline': 'आपकी आवाज़। आपकी प्राथमिकताएं।',
      
      'nav_citizen': 'नागरिक पोर्टल',
      'nav_dashboard': 'सांसद डैशबोर्ड',
      'nav_gcp': 'GCP कंसोल',
      
      'speak_issue': 'अपनी समस्या बोलें',
      'tap_to_record': 'आवाज़ रिकॉर्ड करने के लिए माइक दबाएं',
      'or_choose_category': 'या श्रेणी चुनें',
      'type_message': 'संदेश टाइप करें...',
      'submit': 'जमा करें',
      'my_submissions': 'मेरी शिकायतें',
      'anonymous_mode': 'गुमनाम रूप से जमा करें',
      'language_select': 'भाषा चुनें',
      'photo_upload': 'फ़ोटो जोड़ें',
      'listening': 'सुन रहा हूँ...',
      'processing': 'AI विश्लेषण कर रहा है...',
      'sms_fallback': 'इंटरनेट नहीं? 56789 पर SMS करें',
      
      'cat_water': 'पानी',
      'cat_roads': 'सड़कें',
      'cat_education': 'शिक्षा',
      'cat_health': 'स्वास्थ्य',
      'cat_electricity': 'बिजली',
      'cat_drainage': 'जल निकासी',
      'cat_agriculture': 'कृषि',
      'cat_other': 'अन्य',
      
      'status_submitted': 'जमा किया गया',
      'status_ai_processed': 'AI द्वारा विश्लेषित',
      'status_under_review': 'समीक्षाधीन',
      'status_action_taken': 'कार्रवाई की गई',
      'status_resolved': 'हल हो गया ✓',
      
      'total_submissions': 'कुल शिकायतें',
      'ai_clusters': 'AI समूह',
      'actions_taken': 'कार्रवाइयां',
      'top_priority': 'शीर्ष प्राथमिकता स्कोर',
      'priority_ranker': 'प्राथमिकता सूची',
      'theme_clusters': 'AI विषय समूह',
      'constituency_map': 'निर्वाचन क्षेत्र का नक्शा',
      'competing_projects': 'प्रतिस्पर्धी परियोजनाएं',
      'analytics': 'विश्लेषण',
      'actions': 'कार्रवाइयां',
      'generate_report': 'साप्ताहिक रिपोर्ट बनाएं',
      'demo_mode': 'डेमो मोड',
      
      'priority_score': 'प्राथमिकता स्कोर',
      'demand_weight': 'नागरिक मांग',
      'demographic_weight': 'जनसांख्यिकीय अंतर',
      'infrastructure_weight': 'बुनियादी ढांचे का अंतर',
      'recurrence_weight': 'पुनरावृत्ति',
      
      'action_approve': 'स्वीकृत करें',
      'action_investigate': 'जांच करें',
      'action_forward': 'आगे भेजें',
      'action_reject': 'अस्वीकार करें',
      'mp_action': 'सांसद कार्रवाई',
      
      'gcp_console': 'GCP पाइपलाइन कंसोल',
      'powered_by': 'Google Cloud द्वारा संचालित',
      'clear_logs': 'साफ करें',
      'run_demo': 'डेमो पाइपलाइन चलाएं',
    },
    
    'ta': {
      'app_name': 'மக்கள் முன்னுரிமைகள்',
      'constituency': 'பிரியா நகர் தொகுதி',
      'tagline': 'உங்கள் குரல். உங்கள் முன்னுரிமைகள்.',
      'speak_issue': 'உங்கள் பிரச்சினையை பேசுங்கள்',
      'tap_to_record': 'குரல் பதிவு செய்ய மைக்கை தட்டவும்',
      'or_choose_category': 'அல்லது பிரிவை தேர்ந்தெடுக்கவும்',
      'submit': 'சமர்ப்பிக்கவும்',
      'my_submissions': 'என் புகார்கள்',
      'listening': 'கேட்கிறேன்...',
      'cat_water': 'தண்ணீர்', 'cat_roads': 'சாலைகள்',
      'cat_education': 'கல்வி', 'cat_health': 'சுகாதாரம்',
      'cat_electricity': 'மின்சாரம்', 'cat_agriculture': 'விவசாயம்',
      'cat_other': 'மற்றவை',
      'status_submitted': 'சமர்ப்பிக்கப்பட்டது',
      'status_resolved': 'தீர்க்கப்பட்டது ✓',
      'generate_report': 'வாராந்திர அறிக்கை உருவாக்கு',
      'demo_mode': 'டெமோ பயன்முறை',
      'action_approve': 'அங்கீகரி', 'action_investigate': 'விசாரி',
      'powered_by': 'Google Cloud மூலம் இயக்கப்படுகிறது',
    },
    
    'as': {
      'app_name': 'জনতাৰ অগ্ৰাধিকাৰ',
      'constituency': 'প্ৰিয়া নগৰ সংসদীয় সমষ্টি',
      'tagline': 'আপোনাৰ কণ্ঠ। আপোনাৰ অগ্ৰাধিকাৰ।',
      'speak_issue': 'আপোনাৰ সমস্যা কওক',
      'tap_to_record': 'কণ্ঠ ৰেকৰ্ড কৰিবলৈ মাইক টেপ কৰক',
      'or_choose_category': 'বা শ্ৰেণী বাছক',
      'submit': 'দাখিল কৰক',
      'my_submissions': 'মোৰ অভিযোগসমূহ',
      'listening': 'শুনি আছোঁ...',
      'cat_water': 'পানী', 'cat_roads': 'পথ',
      'cat_education': 'শিক্ষা', 'cat_health': 'স্বাস্থ্য',
      'cat_electricity': 'বিদ্যুৎ', 'cat_agriculture': 'কৃষি',
      'cat_other': 'অন্যান্য',
      'status_submitted': 'দাখিল কৰা হৈছে',
      'status_resolved': 'সমাধান হৈছে ✓',
      'generate_report': 'সাপ্তাহিক প্ৰতিবেদন তৈয়াৰ কৰক',
      'demo_mode': 'ডেমো মোড',
      'action_approve': 'অনুমোদন', 'action_investigate': 'তদন্ত',
      'powered_by': 'Google Cloud দ্বাৰা চালিত',
    },
    
    'bn': {
      'app_name': 'জনগণের অগ্রাধিকার',
      'constituency': 'প্রিয়া নগর সংসদীয় আসন',
      'tagline': 'আপনার কণ্ঠ। আপনার অগ্রাধিকার।',
      'speak_issue': 'আপনার সমস্যা বলুন',
      'tap_to_record': 'ভয়েস রেকর্ড করতে মাইকে ট্যাপ করুন',
      'or_choose_category': 'অথবা বিভাগ বেছে নিন',
      'submit': 'জমা দিন',
      'my_submissions': 'আমার অভিযোগ',
      'listening': 'শুনছি...',
      'cat_water': 'জল', 'cat_roads': 'রাস্তা',
      'cat_education': 'শিক্ষা', 'cat_health': 'স্বাস্থ্য',
      'cat_electricity': 'বিদ্যুৎ', 'cat_agriculture': 'কৃষি',
      'cat_other': 'অন্যান্য',
      'status_submitted': 'জমা দেওয়া হয়েছে',
      'status_resolved': 'সমাধান হয়েছে ✓',
      'generate_report': 'সাপ্তাহিক প্রতিবেদন তৈরি করুন',
      'demo_mode': 'ডেমো মোড',
      'action_approve': 'অনুমোদন', 'action_investigate': 'তদন্ত',
      'powered_by': 'Google Cloud দ্বারা চালিত',
    },
  };

  static String t(String key, {String lang = 'en'}) {
    return _strings[lang]?[key] ?? _strings['en']?[key] ?? key;
  }

  static const List<Map<String, String>> languages = [
    {'code': 'en', 'label': 'EN', 'name': 'English', 'flag': '🇬🇧'},
    {'code': 'hi', 'label': 'हिं', 'name': 'Hindi', 'flag': '🇮🇳'},
    {'code': 'ta', 'label': 'தமி', 'name': 'Tamil', 'flag': '🇮🇳'},
    {'code': 'as', 'label': 'অস', 'name': 'Assamese', 'flag': '🇮🇳'},
    {'code': 'bn', 'label': 'বাং', 'name': 'Bengali', 'flag': '🇮🇳'},
  ];
}
