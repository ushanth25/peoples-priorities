// lib/core/models/models.dart

class Ward {
  final String id;
  final String name;
  final String block;
  final double lat;
  final double lng;
  final int population;
  final double bplPct;
  final double literacy;
  final double waterAccess;
  final double roadAccess;
  final double powerAccess;
  final double nearestPhcKm;
  final double nearestSchoolKm;
  final double schoolEnrollment;
  final String floodRisk;
  final List<String> keyIssues;

  const Ward({
    required this.id, required this.name, required this.block,
    required this.lat, required this.lng, required this.population,
    required this.bplPct, required this.literacy, required this.waterAccess,
    required this.roadAccess, required this.powerAccess,
    required this.nearestPhcKm, required this.nearestSchoolKm,
    required this.schoolEnrollment, required this.floodRisk,
    required this.keyIssues,
  });

  double get infraGapScore {
    // Composite infra gap: higher = worse infrastructure
    double waterGap = 1 - waterAccess;
    double roadGap = 1 - roadAccess;
    double powerGap = 1 - powerAccess;
    double phcGap = (nearestPhcKm / 25).clamp(0, 1);
    double schoolGap = (nearestSchoolKm / 15).clamp(0, 1);
    return (waterGap + roadGap + powerGap + phcGap + schoolGap) / 5;
  }
}

enum SubmissionStatus { submitted, aiProcessed, underReview, actionTaken, resolved }
enum SubmissionUrgency { low, medium, high, critical }

class Submission {
  final String id;
  final String wardId;
  final double lat;
  final double lng;
  final String language;
  final String originalText;
  final String englishText;
  final String category;
  final String subcategory;
  final int severity;
  final String sentiment;
  final SubmissionUrgency urgency;
  final SubmissionStatus status;
  final String citizen;
  final DateTime date;
  final bool hasPhoto;
  final bool hasVoice;
  final String clusterId;
  final double priorityScore;
  final String? mpAction;
  final DateTime? mpActionDate;

  const Submission({
    required this.id, required this.wardId, required this.lat, required this.lng,
    required this.language, required this.originalText, required this.englishText,
    required this.category, required this.subcategory, required this.severity,
    required this.sentiment, required this.urgency, required this.status,
    required this.citizen, required this.date, required this.hasPhoto,
    required this.hasVoice, required this.clusterId, required this.priorityScore,
    this.mpAction, this.mpActionDate,
  });

  String get statusLabel {
    switch (status) {
      case SubmissionStatus.submitted: return 'Submitted';
      case SubmissionStatus.aiProcessed: return 'AI Analyzed';
      case SubmissionStatus.underReview: return 'Under Review';
      case SubmissionStatus.actionTaken: return 'Action Taken';
      case SubmissionStatus.resolved: return 'Resolved ✓';
    }
  }
}

class Cluster {
  final String id;
  final String name;
  final String icon;
  final int count;
  final double avgSeverity;
  final double avgPriority;
  final List<String> topKeywords;
  final String geminiSummary;
  final String geminiResponseDraft;
  final List<String> submissionIds;

  const Cluster({
    required this.id, required this.name, required this.icon,
    required this.count, required this.avgSeverity, required this.avgPriority,
    required this.topKeywords, required this.geminiSummary,
    required this.geminiResponseDraft, required this.submissionIds,
  });
}

class Proposal {
  final String id;
  final String title;
  final String subtitle;
  final String category;
  final String icon;
  final String wardId;
  final int citizenDemand;
  final int studentsAffected;
  final double avgTravelKm;
  final double literacyGap;
  final double bplPct;
  final double estCostLakhs;
  final int beneficiaries;
  final double costPerBeneficiary;
  final double infrastructureGapScore;
  final double demographicUrgency;
  final int aiScore;
  final int aiRank;
  final String annualImpact;
  final String fyRecommendation;

  const Proposal({
    required this.id, required this.title, required this.subtitle,
    required this.category, required this.icon, required this.wardId,
    required this.citizenDemand, required this.studentsAffected,
    required this.avgTravelKm, required this.literacyGap, required this.bplPct,
    required this.estCostLakhs, required this.beneficiaries,
    required this.costPerBeneficiary, required this.infrastructureGapScore,
    required this.demographicUrgency, required this.aiScore, required this.aiRank,
    required this.annualImpact, required this.fyRecommendation,
  });
}

class GcpLogEntry {
  final DateTime timestamp;
  final String service;
  final String emoji;
  final String message;
  final String? details;

  const GcpLogEntry({
    required this.timestamp, required this.service,
    required this.emoji, required this.message, this.details,
  });
}

// Priority weight model (for the adjustable sliders)
class PriorityWeights {
  final double demand;
  final double demographicGap;
  final double infrastructureGap;
  final double recurrence;

  const PriorityWeights({
    this.demand = 0.35,
    this.demographicGap = 0.30,
    this.infrastructureGap = 0.25,
    this.recurrence = 0.10,
  });

  PriorityWeights copyWith({
    double? demand, double? demographicGap,
    double? infrastructureGap, double? recurrence,
  }) {
    return PriorityWeights(
      demand: demand ?? this.demand,
      demographicGap: demographicGap ?? this.demographicGap,
      infrastructureGap: infrastructureGap ?? this.infrastructureGap,
      recurrence: recurrence ?? this.recurrence,
    );
  }

  double get total => demand + demographicGap + infrastructureGap + recurrence;
}
