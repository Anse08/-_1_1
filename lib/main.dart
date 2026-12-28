import 'package:flutter/material.dart';

void main() {
  runApp(const MithaqApp());
}

class MithaqApp extends StatelessWidget {
  const MithaqApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ميثاق — زواج إسلامي',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1B5E4A),
          brightness: Brightness.light,
        ),
      ),
      home: const Directionality(
        textDirection: TextDirection.rtl,
        child: ProfilesScreen(),
      ),
    );
  }
}

class MatchProfile {
  final String alias;
  final int age;
  final String city;
  final String religiosity;
  final String housingView;
  final String workView;
  final int matchScore;
  final bool hasWaliOption;

  const MatchProfile({
    required this.alias,
    required this.age,
    required this.city,
    required this.religiosity,
    required this.housingView,
    required this.workView,
    required this.matchScore,
    required this.hasWaliOption,
  });
}

class ProfilesScreen extends StatefulWidget {
  const ProfilesScreen({super.key});

  @override
  State<ProfilesScreen> createState() => _ProfilesScreenState();
}

class _ProfilesScreenState extends State<ProfilesScreen> {
  final List<MatchProfile> _profiles = const [
    MatchProfile(
      alias: 'أخت بكنية (أم ياسين)',
      age: 27,
      city: 'الجزائر العاصمة',
      religiosity: 'محافظة — صلاة وصيام واهتمام بالعلم الشرعي',
      housingView: 'سكن مستقل عند الإمكان',
      workView: 'تعمل في التعليم وتفضل التوازن الأسري',
      matchScore: 88,
      hasWaliOption: true,
    ),
    MatchProfile(
      alias: 'أخت بكنية (سارة)',
      age: 25,
      city: 'وهران',
      religiosity: 'ملتزمة — تبحث عن شريك يقدّر الحوار والسكينة',
      housingView: 'مرنة حسب الظروف',
      workView: 'تفضل العمل الجزئي أو المشاريع المنزلية',
      matchScore: 82,
      hasWaliOption: true,
    ),
    MatchProfile(
      alias: 'أخت بكنية (هدى)',
      age: 29,
      city: 'قسنطينة',
      religiosity: 'محافظة — تركيز على الاستقرار والوضوح المادي',
      housingView: 'سكن مستقل',
      workView: 'لا تمانع العمل إذا لم يؤثر على البيت',
      matchScore: 79,
      hasWaliOption: false,
    ),
  ];

  final Set<String> _requestedAliases = {};

  void _sendWaliRequest(MatchProfile profile) {
    setState(() {
      _requestedAliases.add(profile.alias);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          profile.hasWaliOption
              ? 'تم إرسال طلب تعارف رسمي عبر الولي إلى ${profile.alias}'
              : 'تم إرسال طلب توافق مبدئي إلى ${profile.alias}',
        ),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('ميثاق — التوافق الجاد'),
        centerTitle: false,
        actions: [
          IconButton(
            tooltip: 'معايير الخصوصية',
            icon: const Icon(Icons.shield_outlined),
            onPressed: () {
              showDialog(
                context: context,
                builder: (ctx) => Directionality(
                  textDirection: TextDirection.rtl,
                  child: AlertDialog(
                    title: const Text('سياسة الخصوصية'),
                    content: const Text(
                      'لا تُعرض الصور للعموم، وتُفعّل محادثة الولي عند القبول المتبادل لضمان الجدية والوضوح.',
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(ctx),
                        child: const Text('حسناً'),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: _profiles.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final profile = _profiles[index];
          final isRequested = _requestedAliases.contains(profile.alias);

          return Card(
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
              side: BorderSide(color: colorScheme.outlineVariant),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 24,
                        backgroundColor: colorScheme.primaryContainer,
                        child: Icon(
                          Icons.verified_user_outlined,
                          color: colorScheme.onPrimaryContainer,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              profile.alias,
                              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                            ),
                            Text(
                              '${profile.age} سنة • ${profile.city}',
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                          ],
                        ),
                      ),
                      Chip(
                        label: Text('توافق ${profile.matchScore}%'),
                        visualDensity: VisualDensity.compact,
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  _InfoRow(label: 'الالتزام', value: profile.religiosity),
                  _InfoRow(label: 'السكن', value: profile.housingView),
                  _InfoRow(label: 'العمل', value: profile.workView),
                  const SizedBox(height: 14),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton.icon(
                      onPressed: isRequested ? null : () => _sendWaliRequest(profile),
                      icon: Icon(
                        isRequested ? Icons.check_circle_outline : Icons.handshake_outlined,
                      ),
                      label: Text(
                        isRequested
                            ? 'تم إرسال الطلب'
                            : profile.hasWaliOption
                                ? 'طلب تواصل عبر الولي'
                                : 'طلب توافق مبدئي',
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;

  const _InfoRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: RichText(
        text: TextSpan(
          style: Theme.of(context).textTheme.bodyMedium,
          children: [
            TextSpan(
              text: '$label: ',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            TextSpan(text: value),
          ],
        ),
      ),
    );
  }
}
