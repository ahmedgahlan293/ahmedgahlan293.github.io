import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

class AboutScreen extends StatefulWidget {
  const AboutScreen({super.key});

  @override
  State<AboutScreen> createState() => _AboutScreenState();
}

class _AboutScreenState extends State<AboutScreen> {
  String _version = '1.0.0';
  final String _privacyUrl = 'https://halaresala.blogspot.com/p/blog-page.html';

  @override
  void initState() {
    super.initState();
    _loadAppInfo();
  }

  Future<void> _loadAppInfo() async {
    final info = await PackageInfo.fromPlatform();
    if (mounted) {
      setState(() {
        _version = info.version;
      });
    }
  }

  Future<void> _openPrivacyPolicy() async {
    final url = Uri.parse(_privacyUrl);
    try {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('تعذر فتح المتصفح، تأكد من اتصالك بالإنترنت')),
        );
      }
    }
  }

  Future<void> _rateApp() async {
    try {
      final info = await PackageInfo.fromPlatform();
      final url = Uri.https(
        'play.google.com',
        '/store/apps/details',
        {'id': info.packageName},
      );
      if (await launchUrl(url, mode: LaunchMode.externalApplication)) {
        return;
      }
    } catch (_) {
      // Show the same message if launching throws or returns false.
    }
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('تعذّر فتح صفحة التطبيق على Google Play')),
    );
  }

  Future<void> _shareApp() async {
    final info = await PackageInfo.fromPlatform();
    final url = Uri.https(
      'play.google.com',
      '/store/apps/details',
      {'id': info.packageName},
    );
    await SharePlus.instance.share(
      ShareParams(
        text: 'حمّل تطبيق "حالة ورسالة" لأجمل الحالات والاقتباسات وتصميم البطاقات:\n$url',
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final cardColor = isDark ? const Color(0xFF1E222D) : Colors.white;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'حول التطبيق',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: cardColor,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 10,
                  ),
                ],
              ),
              child: Column(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(22),
                    child: Image.asset(
                      'assets/icon.png',
                      width: 95,
                      height: 95,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(height: 14),
                  const Text(
                    'حالة ورسالة',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE91E63).withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      'الإصدار $_version',
                      style: const TextStyle(
                        color: Color(0xFFE91E63),
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'تطبيقك اليومي لأجمل الحالات، الرسائل، والأدعية الجاهزة للنسخ والمشاركة، مع استوديو متكامل لتحويل النصوص إلى بطاقات مصورة بتصميم عصري.',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 14.5, height: 1.6),
                  ),
                  const Divider(height: 28),
                  const Align(
                    alignment: Alignment.centerRight,
                    child: Text(
                      'أبرز مميزات التطبيق:',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  _buildFeatureRow(Icons.auto_awesome_rounded, 'أقسام متنوعة ومحدثة باستمرار'),
                  _buildFeatureRow(Icons.palette_rounded, 'تحويل أي حالة إلى صورة جذابة بلمسة واحدة'),
                  _buildFeatureRow(Icons.favorite_rounded, 'حفظ الحالات في المفضلة للعمل بدون إنترنت'),
                  _buildFeatureRow(Icons.copy_rounded, 'نسخ ومشاركة سريعة مباشرة لتطبيقات التواصل'),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Container(
              decoration: BoxDecoration(
                color: cardColor,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 10,
                  ),
                ],
              ),
              child: Column(
                children: [
                  ListTile(
                    leading: const Icon(Icons.privacy_tip_rounded, color: Color(0xFF3F51B5)),
                    title: const Text('سياسة الخصوصية', style: TextStyle(fontWeight: FontWeight.w600)),
                    trailing: const Icon(Icons.open_in_new_rounded, size: 18),
                    onTap: _openPrivacyPolicy,
                  ),
                  const Divider(height: 1),
                  ListTile(
                    leading: const Icon(Icons.star_rounded, color: Color(0xFFFF9800)),
                    title: const Text('تقييم التطبيق', style: TextStyle(fontWeight: FontWeight.w600)),
                    trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 16),
                    onTap: _rateApp,
                  ),
                  const Divider(height: 1),
                  ListTile(
                    leading: const Icon(Icons.share_rounded, color: Color(0xFF009688)),
                    title: const Text('مشاركة التطبيق', style: TextStyle(fontWeight: FontWeight.w600)),
                    trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 16),
                    onTap: _shareApp,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 28),
            const Text(
              'جميع الحقوق محفوظة © 2026 تطبيق حالة ورسالة',
              style: TextStyle(fontSize: 13, color: Colors.grey),
            ),
            const SizedBox(height: 6),
            const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'صُنع بـ ',
                  style: TextStyle(fontSize: 13.5, fontWeight: FontWeight.w600),
                ),
                Icon(Icons.favorite_rounded, color: Color(0xFFE91E63), size: 16),
                Text(
                  ' للمستخدمين',
                  style: TextStyle(fontSize: 13.5, fontWeight: FontWeight.w600),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFeatureRow(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        children: [
          Icon(icon, size: 18, color: const Color(0xFF009688)),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }
}