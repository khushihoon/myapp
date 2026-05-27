import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/models.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  int _doneSteps = 0;
  int _appliedJobs = 0;

  @override
  void initState() {
    super.initState();
    _loadStats();
  }

  Future<void> _loadStats() async {
    final prefs = await SharedPreferences.getInstance();
    int done = 0;
    for (int i = 1; i <= 9; i++) {
      if (prefs.getBool('step_$i') ?? false) done++;
    }
    setState(() {
      _doneSteps = done;
      _appliedJobs = prefs.getInt('applied_jobs') ?? 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F0F1A),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              // Avatar
              Container(
                width: 90,
                height: 90,
                decoration: BoxDecoration(
                  color: const Color(0xFF7C3AED),
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: const Color(0xFFA78BFA),
                    width: 2,
                  ),
                ),
                child: const Icon(Icons.person, size: 48, color: Colors.white),
              ),
              const SizedBox(height: 14),
              const Text(
                'Khushi',
                style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.white),
              ),
              const SizedBox(height: 4),
              const Text(
                'AI Career Explorer · Agra, India 🇮🇳',
                style:
                    TextStyle(fontSize: 13, color: Color(0xFF888899)),
              ),
              const SizedBox(height: 24),

              // Stats
              Row(
                children: [
                  _statCard('${_appliedJobs}', 'Jobs Applied'),
                  const SizedBox(width: 10),
                  _statCard('$_doneSteps', 'Steps Done'),
                  const SizedBox(width: 10),
                  _statCard('${_doneSteps > 0 ? (_doneSteps * 11) : 0}', 'XP Points'),
                ],
              ),
              const SizedBox(height: 24),

              // Progress
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFF1A1A2E),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: const Color(0xFF2A2A40)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Roadmap Progress',
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.w600)),
                    const SizedBox(height: 10),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: LinearProgressIndicator(
                        value: _doneSteps / 9,
                        minHeight: 8,
                        backgroundColor: const Color(0xFF0F0F20),
                        valueColor: const AlwaysStoppedAnimation(
                            Color(0xFF7C3AED)),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '$_doneSteps / 9 steps completed',
                      style: const TextStyle(
                          fontSize: 12, color: Color(0xFF888899)),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // Menu items
              _menuItem(Icons.bookmark_outline, 'Saved Jobs', () {}),
              _menuItem(Icons.notifications_outlined, 'Job Alerts', () {}),
              _menuItem(Icons.description_outlined, 'My Resume', () {}),
              _menuItem(Icons.star_outline, 'Rate the App', () {}),
              _menuItem(Icons.share_outlined, 'Share with Friends', () {}),
              _menuItem(
                Icons.rocket_launch_outlined,
                'Play Store Launch Guide',
                () => _showPlayStoreGuide(context),
                isHighlight: true,
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _statCard(String num, String label) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: const Color(0xFF1A1A2E),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: const Color(0xFF2A2A40)),
        ),
        child: Column(
          children: [
            Text(num,
                style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFFA78BFA))),
            const SizedBox(height: 4),
            Text(label,
                style: const TextStyle(
                    fontSize: 11, color: Color(0xFF888899))),
          ],
        ),
      ),
    );
  }

  Widget _menuItem(IconData icon, String label, VoidCallback onTap,
      {bool isHighlight = false}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: const Color(0xFF1A1A2E),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: isHighlight
                ? const Color(0xFF4ADE80).withOpacity(0.4)
                : const Color(0xFF2A2A40),
          ),
        ),
        child: Row(
          children: [
            Icon(icon,
                color: isHighlight
                    ? const Color(0xFF4ADE80)
                    : const Color(0xFFA78BFA),
                size: 22),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                label,
                style: TextStyle(
                  fontSize: 14,
                  color: isHighlight
                      ? const Color(0xFF4ADE80)
                      : const Color(0xFFDDDDEE),
                ),
              ),
            ),
            const Icon(Icons.chevron_right,
                color: Color(0xFF444455), size: 20),
          ],
        ),
      ),
    );
  }

  void _showPlayStoreGuide(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1A1A2E),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('🚀 Play Store Launch Guide',
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white)),
            const SizedBox(height: 16),
            ...[
              '1. Add all your code to Flutter project',
              '2. Run: flutter build appbundle --release',
              '3. Create Google Play Console account (\$25)',
              '4. Upload .aab file under "Production"',
              '5. Add screenshots (at least 2)',
              '6. Fill store listing (title, description)',
              '7. Set content rating & pricing (Free)',
              '8. Submit for review (2–7 days)',
            ].map((s) => Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Text(s,
                      style: const TextStyle(
                          fontSize: 13, color: Color(0xFF888899), height: 1.4)),
                )),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }
}
