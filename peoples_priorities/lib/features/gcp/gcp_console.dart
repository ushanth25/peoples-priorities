// lib/features/gcp/gcp_console.dart
// Full GCP Pipeline Console view — the "judge wow" screen

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_theme.dart';
import '../../core/providers/app_state.dart';
import '../../core/models/models.dart';

class GcpConsole extends StatefulWidget {
  const GcpConsole({super.key});
  @override
  State<GcpConsole> createState() => _GcpConsoleState();
}

class _GcpConsoleState extends State<GcpConsole> {
  final ScrollController _scrollController = ScrollController();
  bool _showDetails = false;

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300), curve: Curves.easeOut,
        );
      }
    });

    return Scaffold(
      backgroundColor: const Color(0xFF0D1117),
      body: Column(children: [
        _buildHeader(state),
        // Architecture diagram
        _buildArchitectureDiagram(),
        const Divider(color: Color(0xFF21262D), height: 1),
        // Console logs
        Expanded(
          child: state.logs.isEmpty
              ? _buildEmptyState(state)
              : _buildLogList(state),
        ),
        _buildFooter(state),
      ]),
    );
  }

  Widget _buildHeader(AppState state) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      decoration: const BoxDecoration(
        color: Color(0xFF161B22),
        border: Border(bottom: BorderSide(color: Color(0xFF21262D))),
      ),
      child: Row(children: [
        const Icon(Icons.terminal, color: Color(0xFF7EE787), size: 18),
        const SizedBox(width: 10),
        const Text('GCP Pipeline Console',
          style: TextStyle(fontWeight: FontWeight.w700, color: Colors.white, fontSize: 14)),
        const SizedBox(width: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
          decoration: BoxDecoration(
            color: const Color(0xFF1F6FEB).withOpacity(0.2),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: const Color(0xFF1F6FEB).withOpacity(0.5)),
          ),
          child: const Text('Gemini 1.5 Pro · STT v2 · BigQuery · Firebase',
            style: TextStyle(fontSize: 10, color: Color(0xFF79C0FF))),
        ),
        const Spacer(),
        Row(children: [
          Text('${state.logs.length} entries',
            style: const TextStyle(fontSize: 12, color: Color(0xFF8B949E))),
          const SizedBox(width: 12),
          Switch(
            value: _showDetails, onChanged: (v) => setState(() => _showDetails = v),
            activeColor: const Color(0xFF7EE787),
            materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
          const Text('Show JSON', style: TextStyle(fontSize: 11, color: Color(0xFF8B949E))),
          const SizedBox(width: 12),
          TextButton.icon(
            onPressed: state.clearLogs,
            icon: const Icon(Icons.delete_outline, size: 14, color: Color(0xFF8B949E)),
            label: const Text('Clear', style: TextStyle(fontSize: 12, color: Color(0xFF8B949E))),
          ),
        ]),
      ]),
    );
  }

  Widget _buildArchitectureDiagram() {
    final services = [
      ('🎙️', 'Speech-to-Text v2', 'as-IN · bn-IN · hi-IN', const Color(0xFF1F6FEB)),
      ('🌐', 'Translation API', 'NMT · 5 languages', const Color(0xFF238636)),
      ('🤖', 'Vertex AI / Gemini', '1.5 Pro · clustering', const Color(0xFF8B5CF6)),
      ('🗄️', 'BigQuery', 'Census + NFHS-5 JOIN', const Color(0xFFDB6D28)),
      ('🔥', 'Firebase', 'Realtime DB sync', const Color(0xFFEF4444)),
      ('☁️', 'Cloud Storage', 'Photos · Reports', const Color(0xFF6B7280)),
    ];
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      color: const Color(0xFF161B22),
      child: Row(
        children: services.asMap().entries.map((entry) {
          final i = entry.key;
          final svc = entry.value;
          return Row(mainAxisSize: MainAxisSize.min, children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: svc.$4.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: svc.$4.withOpacity(0.4)),
              ),
              child: Column(mainAxisSize: MainAxisSize.min, children: [
                Text(svc.$1, style: const TextStyle(fontSize: 14)),
                Text(svc.$2, style: TextStyle(fontSize: 9, color: svc.$4, fontWeight: FontWeight.w600)),
                Text(svc.$3, style: const TextStyle(fontSize: 8, color: Color(0xFF8B949E))),
              ]),
            ),
            if (i < services.length - 1)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 6),
                child: Icon(Icons.arrow_forward, size: 12, color: const Color(0xFF8B949E).withOpacity(0.5)),
              ),
          ]);
        }).toList(),
      ),
    );
  }

  Widget _buildEmptyState(AppState state) {
    return Center(
      child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        const Text('⚡', style: TextStyle(fontSize: 48)),
        const SizedBox(height: 16),
        const Text('GCP Pipeline ready.',
          style: TextStyle(color: Color(0xFF7EE787), fontSize: 16, fontFamily: 'monospace')),
        const SizedBox(height: 8),
        const Text('Submit a citizen request or run the demo pipeline to see the AI in action.',
          style: TextStyle(color: Color(0xFF8B949E), fontSize: 13), textAlign: TextAlign.center),
        const SizedBox(height: 24),
        ElevatedButton.icon(
          onPressed: state.gcpRunning ? null : state.runDemoPipeline,
          icon: state.gcpRunning
              ? const SizedBox(width: 14, height: 14, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
              : const Icon(Icons.play_arrow, size: 16),
          label: Text(state.gcpRunning ? 'Running...' : '▶  Run Demo Pipeline'),
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF238636),
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          ),
        ),
      ]),
    );
  }

  Widget _buildLogList(AppState state) {
    return ListView.builder(
      controller: _scrollController,
      padding: const EdgeInsets.all(16),
      itemCount: state.logs.length,
      itemBuilder: (context, i) {
        final log = state.logs[i];
        return _LogEntry(log: log, showDetails: _showDetails, index: i);
      },
    );
  }

  Widget _buildFooter(AppState state) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: const BoxDecoration(
        color: Color(0xFF161B22),
        border: Border(top: BorderSide(color: Color(0xFF21262D))),
      ),
      child: Row(children: [
        if (state.gcpRunning) ...[
          const SizedBox(width: 12, height: 12,
            child: CircularProgressIndicator(strokeWidth: 2, color: Color(0xFF7EE787))),
          const SizedBox(width: 8),
          const Text('Processing...', style: TextStyle(color: Color(0xFF7EE787), fontSize: 12, fontFamily: 'monospace')),
        ] else
          const Text('\$  waiting for input_', style: TextStyle(color: Color(0xFF8B949E), fontSize: 12, fontFamily: 'monospace')),
        const Spacer(),
        ElevatedButton.icon(
          onPressed: state.gcpRunning ? null : state.runDemoPipeline,
          icon: const Icon(Icons.play_arrow, size: 14),
          label: const Text('Run Demo Pipeline', style: TextStyle(fontSize: 12)),
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF238636),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            minimumSize: Size.zero,
          ),
        ),
      ]),
    );
  }
}

class _LogEntry extends StatefulWidget {
  final GcpLogEntry log;
  final bool showDetails;
  final int index;
  const _LogEntry({required this.log, required this.showDetails, required this.index});
  @override
  State<_LogEntry> createState() => _LogEntryState();
}

class _LogEntryState extends State<_LogEntry> with SingleTickerProviderStateMixin {
  late AnimationController _anim;
  late Animation<double> _slide;
  bool _expanded = false;

  @override
  void initState() {
    super.initState();
    _anim = AnimationController(duration: const Duration(milliseconds: 300), vsync: this)..forward();
    _slide = CurvedAnimation(parent: _anim, curve: Curves.easeOut);
  }

  @override
  void dispose() { _anim.dispose(); super.dispose(); }

  Color get _serviceColor {
    final s = widget.log.service.toLowerCase();
    if (s.contains('speech')) return const Color(0xFF1F6FEB);
    if (s.contains('translat')) return const Color(0xFF238636);
    if (s.contains('gemini') || s.contains('vertex')) return const Color(0xFF8B5CF6);
    if (s.contains('bigquery')) return const Color(0xFFDB6D28);
    if (s.contains('firebase')) return const Color(0xFFEF4444);
    return const Color(0xFF6B7280);
  }

  @override
  Widget build(BuildContext context) {
    final ts = widget.log.timestamp;
    final timeStr = '${ts.hour.toString().padLeft(2,'0')}:${ts.minute.toString().padLeft(2,'0')}:${ts.second.toString().padLeft(2,'0')}';

    return SlideTransition(
      position: Tween<Offset>(begin: const Offset(-0.05, 0), end: Offset.zero).animate(_slide),
      child: FadeTransition(
        opacity: _slide,
        child: GestureDetector(
          onTap: () => setState(() => _expanded = !_expanded),
          child: Container(
            margin: const EdgeInsets.only(bottom: 6),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: _expanded ? _serviceColor.withOpacity(0.05) : Colors.transparent,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: _expanded ? _serviceColor.withOpacity(0.3) : Colors.transparent,
              ),
            ),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(children: [
                Text(timeStr, style: const TextStyle(
                  fontSize: 11, color: Color(0xFF8B949E), fontFamily: 'monospace')),
                const SizedBox(width: 12),
                Text(widget.log.emoji, style: const TextStyle(fontSize: 13)),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: _serviceColor.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(widget.log.service,
                    style: TextStyle(fontSize: 9, color: _serviceColor, fontWeight: FontWeight.w600)),
                ),
                const SizedBox(width: 10),
                Expanded(child: Text(widget.log.message,
                  style: const TextStyle(fontSize: 12, color: Color(0xFF7EE787), fontFamily: 'monospace'))),
                if (widget.log.details != null)
                  Icon(_expanded ? Icons.expand_less : Icons.expand_more,
                    size: 14, color: const Color(0xFF8B949E)),
              ]),
              if ((_expanded || widget.showDetails) && widget.log.details != null)
                Container(
                  margin: const EdgeInsets.only(top: 8, left: 24),
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: const Color(0xFF0D1117),
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(color: _serviceColor.withOpacity(0.2)),
                  ),
                  child: Text(widget.log.details!,
                    style: const TextStyle(fontSize: 11, color: Color(0xFF79C0FF),
                      fontFamily: 'monospace', height: 1.5)),
                ),
            ]),
          ),
        ),
      ),
    );
  }
}


