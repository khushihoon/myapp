import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/models.dart';

class RoadmapScreen extends StatefulWidget {
  const RoadmapScreen({super.key});

  @override
  State<RoadmapScreen> createState() => _RoadmapScreenState();
}

class _RoadmapScreenState extends State<RoadmapScreen> {
  late List<RoadmapStep> _steps;

  @override
  void initState() {
    super.initState();
    _steps = buildRoadmap();
    _loadProgress();
  }

  Future<void> _loadProgress() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      for (final s in _steps) {
        s.isDone = prefs.getBool('step_${s.number}') ?? false;
      }
    });
  }

  Future<void> _toggleStep(RoadmapStep step) async {
    final prefs = await SharedPreferences.getInstance();
    setState(() => step.isDone = !step.isDone);
    await prefs.setBool('step_${step.number}', step.isDone);
  }

  int get _doneCount => _steps.where((s) => s.isDone).length;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F0F1A),
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'AI Career Roadmap 🗺️',
                      style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.white),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      '$_doneCount / ${_steps.length} steps completed',
                      style: const TextStyle(
                          color: Color(0xFF888899), fontSize: 14),
                    ),
                    const SizedBox(height: 14),

                    // Progress bar
                    ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: LinearProgressIndicator(
                        value: _doneCount / _steps.length,
                        minHeight: 8,
                        backgroundColor: const Color(0xFF1A1A2E),
                        valueColor: const AlwaysStoppedAnimation(
                            Color(0xFF7C3AED)),
                      ),
                    ),
                    const SizedBox(height: 22),

                    // Salary chart
                    _SalaryChart(),
                    const SizedBox(height: 22),

                    const Text(
                      'Your Learning Path',
                      style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white),
                    ),
                    const SizedBox(height: 14),
                  ],
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, i) {
                    final step = _steps[i];
                    return _RoadmapCard(
                      step: step,
                      onToggle: () => _toggleStep(step),
                    ).animate().fadeIn(delay: Duration(milliseconds: i * 60));
                  },
                  childCount: _steps.length,
                ),
              ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 20)),
          ],
        ),
      ),
    );
  }
}

class _SalaryChart extends StatelessWidget {
  final List<Map<String, dynamic>> data = const [
    {'role': 'NLP Eng', 'lpa': 18, 'pct': 0.55},
    {'role': 'ML Eng', 'lpa': 22, 'pct': 0.68},
    {'role': 'Data Sci', 'lpa': 28, 'pct': 0.85},
    {'role': 'AI Eng', 'lpa': 32, 'pct': 1.0},
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A2E),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF2A2A40)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '💰 Average Salaries in India',
            style: TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 14),
          ...data.map((d) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Row(
                  children: [
                    SizedBox(
                      width: 68,
                      child: Text(d['role'],
                          style: const TextStyle(
                              color: Color(0xFF888899), fontSize: 11)),
                    ),
                    Expanded(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(20),
                        child: LinearProgressIndicator(
                          value: d['pct'],
                          minHeight: 7,
                          backgroundColor: const Color(0xFF0F0F20),
                          valueColor: const AlwaysStoppedAnimation(
                              Color(0xFF7C3AED)),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      '₹${d["lpa"]}L',
                      style: const TextStyle(
                          color: Color(0xFFA78BFA),
                          fontSize: 12,
                          fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
              )),
        ],
      ),
    );
  }
}

class _RoadmapCard extends StatelessWidget {
  final RoadmapStep step;
  final VoidCallback onToggle;
  const _RoadmapCard({required this.step, required this.onToggle});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A2E),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: step.isDone
              ? const Color(0xFF7C3AED).withOpacity(0.5)
              : const Color(0xFF2A2A40),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: step.isDone
                  ? const Color(0xFF7C3AED)
                  : const Color(0xFF0F0F20),
              shape: BoxShape.circle,
              border: Border.all(
                color: step.isDone
                    ? const Color(0xFF7C3AED)
                    : const Color(0xFF2A2A40),
              ),
            ),
            child: Center(
              child: step.isDone
                  ? const Icon(Icons.check, size: 18, color: Colors.white)
                  : Text(
                      '${step.number}',
                      style: const TextStyle(
                          color: Color(0xFF888899),
                          fontSize: 14,
                          fontWeight: FontWeight.bold),
                    ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  step.title,
                  style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: step.isDone
                          ? const Color(0xFFA78BFA)
                          : Colors.white),
                ),
                const SizedBox(height: 3),
                Text(step.subtitle,
                    style: const TextStyle(
                        fontSize: 12, color: Color(0xFF888899))),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 6,
                  runSpacing: 4,
                  children: step.topics.map((t) => Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: const Color(0xFF0F0F20),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(t,
                        style: const TextStyle(
                            fontSize: 10,
                            color: Color(0xFF666677))),
                  )).toList(),
                ),
              ],
            ),
          ),
          GestureDetector(
            onTap: onToggle,
            child: Icon(
              step.isDone
                  ? Icons.check_circle
                  : Icons.radio_button_unchecked,
              color: step.isDone
                  ? const Color(0xFF7C3AED)
                  : const Color(0xFF444455),
              size: 24,
            ),
          ),
        ],
      ),
    );
  }
}
