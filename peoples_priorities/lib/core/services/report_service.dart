// lib/core/services/report_service.dart
import 'dart:typed_data';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import '../models/models.dart';

class ReportService {
  static Future<void> generateAndPrintReport({
    required String constituency,
    required List<Submission> submissions,
    required List<Cluster> clusters,
  }) async {
    await Printing.layoutPdf(
      name: 'weekly_briefing_report.pdf',
      onLayout: (PdfPageFormat format) async {
        final pdf = pw.Document();

        // Sort submissions by priority score
        final sortedSubs = List<Submission>.from(submissions)
          ..sort((a, b) => b.priorityScore.compareTo(a.priorityScore));

        pdf.addPage(
          pw.MultiPage(
            pageFormat: format,
            build: (pw.Context context) {
              return [
                // Header
                pw.Container(
                  padding: const pw.EdgeInsets.only(bottom: 20),
                  decoration: const pw.BoxDecoration(
                    border: pw.Border(bottom: pw.BorderSide(color: PdfColors.indigo, width: 2)),
                  ),
                  child: pw.Row(
                    mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                    children: [
                      pw.Column(
                        crossAxisAlignment: pw.CrossAxisAlignment.start,
                        children: [
                          pw.Text(
                            "PEOPLE'S PRIORITIES",
                            style: pw.TextStyle(
                              fontSize: 24,
                              fontWeight: pw.FontWeight.bold,
                              color: PdfColors.indigo,
                            ),
                          ),
                          pw.Text(
                            "Weekly Decision-Making Briefing",
                            style: const pw.TextStyle(
                              fontSize: 14,
                              color: PdfColors.grey700,
                            ),
                          ),
                        ],
                      ),
                      pw.Column(
                        crossAxisAlignment: pw.CrossAxisAlignment.end,
                        children: [
                          pw.Text(constituency, style: pw.TextStyle(fontWeight: pw.FontWeight.bold)),
                          pw.Text("Date: ${DateTime.now().toString().split(' ')[0]}"),
                        ],
                      ),
                    ],
                  ),
                ),
                pw.SizedBox(height: 20),

                // Statistics Cards
                pw.Row(
                  mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                  children: [
                    _statBox("Total Grievances", submissions.length.toString()),
                    _statBox("AI Theme Clusters", clusters.length.toString()),
                    _statBox(
                      "Actions Taken",
                      submissions.where((s) => s.mpAction != null).length.toString(),
                    ),
                    _statBox(
                      "Critical Severity",
                      submissions.where((s) => s.severity >= 9).length.toString(),
                    ),
                  ],
                ),
                pw.SizedBox(height: 25),

                // Top Priorities Title
                pw.Text(
                  "Top Ranked Actionable Grievances (By Priority Score)",
                  style: pw.TextStyle(
                    fontSize: 16,
                    fontWeight: pw.FontWeight.bold,
                    color: PdfColors.indigo,
                  ),
                ),
                pw.SizedBox(height: 10),

                // Table of top 5 submissions
                pw.TableHelper.fromTextArray(
                  headers: ['Rank', 'ID', 'Category', 'Ward', 'Citizen', 'Priority Score', 'Action Taken'],
                  data: List<List<String>>.generate(
                    sortedSubs.take(5).length,
                    (index) {
                      final s = sortedSubs[index];
                      return [
                        '#${index + 1}',
                        s.id,
                        s.category,
                        s.wardId,
                        s.citizen,
                        s.priorityScore.toStringAsFixed(1),
                        s.mpAction ?? 'Pending Review',
                      ];
                    },
                  ),
                  headerStyle: pw.TextStyle(fontWeight: pw.FontWeight.bold, color: PdfColors.white),
                  headerDecoration: const pw.BoxDecoration(color: PdfColors.indigo),
                  rowDecoration: const pw.BoxDecoration(
                    border: pw.Border(bottom: pw.BorderSide(color: PdfColors.grey300)),
                  ),
                  cellAlignment: pw.Alignment.centerLeft,
                  cellPadding: const pw.EdgeInsets.all(6),
                ),
                pw.SizedBox(height: 25),

                // AI Theme Clusters Section
                pw.Text(
                  "AI Theme Clusters & Summaries (Vertex AI / Gemini)",
                  style: pw.TextStyle(
                    fontSize: 16,
                    fontWeight: pw.FontWeight.bold,
                    color: PdfColors.indigo,
                  ),
                ),
                pw.SizedBox(height: 10),

                ...clusters.map((cluster) {
                  return pw.Container(
                    margin: const pw.EdgeInsets.only(bottom: 12),
                    padding: const pw.EdgeInsets.all(10),
                    decoration: pw.BoxDecoration(
                      color: PdfColors.grey100,
                      borderRadius: const pw.BorderRadius.all(pw.Radius.circular(6)),
                      border: pw.Border.all(color: PdfColors.grey300),
                    ),
                    child: pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                        pw.Row(
                          mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                          children: [
                            pw.Text(
                              "${cluster.icon} ${cluster.name}",
                              style: pw.TextStyle(fontWeight: pw.FontWeight.bold, fontSize: 12),
                            ),
                            pw.Text(
                              "Count: ${cluster.count} | Avg Score: ${cluster.avgPriority.toStringAsFixed(1)}",
                              style: const pw.TextStyle(color: PdfColors.grey700, fontSize: 10),
                            ),
                          ],
                        ),
                        pw.SizedBox(height: 6),
                        pw.Text(
                          cluster.geminiSummary,
                          style: const pw.TextStyle(fontSize: 10, color: PdfColors.grey800),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ];
            },
          ),
        );

        return pdf.save();
      },
    );
  }

  static pw.Widget _statBox(String label, String value) {
    return pw.Container(
      width: 110,
      padding: const pw.EdgeInsets.all(10),
      decoration: pw.BoxDecoration(
        color: PdfColors.grey100,
        borderRadius: const pw.BorderRadius.all(pw.Radius.circular(6)),
        border: pw.Border.all(color: PdfColors.grey300),
      ),
      child: pw.Column(
        children: [
          pw.Text(
            value,
            style: pw.TextStyle(
              fontSize: 18,
              fontWeight: pw.FontWeight.bold,
              color: PdfColors.indigo,
            ),
          ),
          pw.SizedBox(height: 4),
          pw.Text(
            label,
            textAlign: pw.TextAlign.center,
            style: const pw.TextStyle(fontSize: 8, color: PdfColors.grey700),
          ),
        ],
      ),
    );
  }
}
