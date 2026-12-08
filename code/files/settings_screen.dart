import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/localization/app_localizations.dart';
import '../../core/theme/app_colors.dart';
import '../../services/notification_service.dart';
import '../../services/subscription_service.dart';
import '../../services/account_deletion_service.dart';
import '../providers/app_providers.dart';
import '../widgets/premium_banner.dart';
import '../widgets/top_notification.dart';
import 'subscription_screen.dart';
import 'account_info_screen.dart';
import 'about_screen.dart';
import 'login_screen.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  SubscriptionPlan _currentPlan = SubscriptionPlan.none;
  int _daysLeft = 0;
  String _expiryStr = '—';
  bool _subLoading = true;

  bool _notificationsEnabled = true;

  bool _deletingAccount = false;

  @override
  void initState() {
    super.initState();
    _loadSubscriptionState();
    _loadNotificationsState();
  }

  Future<void> _loadSubscriptionState() async {
    final plan = await SubscriptionService.getCurrentPlan();
    final days = await SubscriptionService.daysRemaining();
    final expiry = await SubscriptionService.expiryDateString();
    if (mounted) {
      setState(() {
        _currentPlan = plan;
        _daysLeft = days;
        _expiryStr = expiry;
        _subLoading = false;
      });
    }
  }

  Future<void> _loadNotificationsState() async {
    if (mounted) {
      setState(() {
        _notificationsEnabled = NotificationService.areNotificationsEnabled();
      });
    }
  }

  Future<void> _toggleNotifications(bool value) async {
    setState(() => _notificationsEnabled = value);

    try {
      await NotificationService.setNotificationsEnabled(value);

      if (mounted) {
        TopNotification.show(
          context,
          value
              ? AppLocalizations.t(context, 'notifications_enabled_msg')
              : AppLocalizations.t(context, 'notifications_disabled_msg'),
          type: value ? NotificationType.success : NotificationType.info,
        );
      }
    } catch (e) {
      if (mounted) {
        setState(() => _notificationsEnabled = !value);
        TopNotification.show(
          context,
          AppLocalizations.t(context, 'failed_update_notifications'),
          type: NotificationType.error,
        );
      }
    }
  }

  Future<void> _openSubscriptionScreen() async {
    final result = await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (context) => const SubscriptionScreen()),
    );

    if (result == true) {
      await _loadSubscriptionState();
    }
  }

  String _getUserInitial(AuthProvider auth) {
    if (auth.currentUser?.displayName != null &&
        auth.currentUser!.displayName.isNotEmpty) {
      return auth.currentUser!.displayName[0].toUpperCase();
    }
    if (auth.currentUser?.email != null && auth.currentUser!.email.isNotEmpty) {
      return auth.currentUser!.email[0].toUpperCase();
    }
    return 'U';
  }

  Future<void> _showLanguageDialog() async {
    final localeProvider = context.read<LocaleProvider>();
    final currentCode = localeProvider.locale.languageCode;

    await showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(
          AppLocalizations.t(context, 'choose_language'),
          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildLanguageOption(context, '🇸🇦  العربية', 'ar', currentCode == 'ar'),
            const SizedBox(height: 8),
            _buildLanguageOption(context, '🇬🇧  English', 'en', currentCode == 'en'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(
              AppLocalizations.t(context, 'cancel'),
              style: const TextStyle(color: AppColors.textHint),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLanguageOption(BuildContext context, String label, String code, bool isSelected) {
    return GestureDetector(
      onTap: () {
        context.read<LocaleProvider>().setLocale(Locale(code));
        Navigator.pop(context);
        setState(() {});
      },
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary.withValues(alpha: 0.15) : AppColors.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: isSelected ? AppColors.primary : AppColors.border),
        ),
        child: Row(
          children: [
            Icon(
              isSelected ? Icons.radio_button_checked : Icons.radio_button_unchecked,
              color: isSelected ? AppColors.primary : AppColors.textHint,
              size: 22,
            ),
            const SizedBox(width: 12),
            Text(
              label,
              style: TextStyle(
                color: isSelected ? Colors.white : AppColors.textSecondary,
                fontSize: 14,
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }
  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final localeProvider = context.watch<LocaleProvider>();
    final currentLangCode = localeProvider.locale.languageCode;
    final currentLangName = currentLangCode == 'ar'
        ? AppLocalizations.t(context, 'language_arabic')
        : AppLocalizations.t(context, 'language_english');

    return Scaffold(
      appBar: AppBar(
        title: Text(AppLocalizations.t(context, 'settings_title')),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (!_subLoading && _currentPlan == SubscriptionPlan.none) ...[
              PremiumBanner(onSubscribe: () => _openSubscriptionScreen()),
              const SizedBox(height: 24),
            ],
            _buildSectionTitle(AppLocalizations.t(context, 'account_section')),
            const SizedBox(height: 8),
            Container(
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  ListTile(
                    onTap: () {
                      Navigator.push(context,
                        MaterialPageRoute(builder: (_) => const AccountInfoScreen()));
                    },
                    leading: Container(
                      width: 40,
                      height: 40,
                      decoration: const BoxDecoration(
                        gradient: AppColors.primaryGradient,
                        shape: BoxShape.circle,
                      ),
                      child: ClipOval(
                        child: (auth.isLoggedIn && !auth.isGuest && auth.photoURL != null && auth.photoURL!.isNotEmpty)
                            ? Image.network(auth.photoURL!, fit: BoxFit.cover, width: 40, height: 40,
                                errorBuilder: (_, __, ___) => Center(
                                  child: Text(_getUserInitial(auth),
                                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800))))
                            : Center(
                                child: auth.isLoggedIn && !auth.isGuest
                                    ? Text(_getUserInitial(auth),
                                        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800))
                                    : const Icon(Icons.person, color: Colors.white)),
                      ),
                    ),
                    title: Text(
                      auth.isGuest
                          ? AppLocalizations.t(context, 'guest_user')
                          : (auth.currentUser?.displayName ?? auth.currentUser?.email ?? AppLocalizations.t(context, 'user')),
                      style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w700),
                    ),
                    subtitle: Text(
                      auth.isGuest ? AppLocalizations.t(context, 'not_logged_in') : (auth.currentUser?.email ?? ''),
                      style: const TextStyle(color: AppColors.textHint, fontSize: 11),
                    ),
                    trailing: const Icon(Icons.chevron_right, color: AppColors.textHint),
                  ),
                  const Divider(color: AppColors.border, height: 1),
                  if (_currentPlan != SubscriptionPlan.none)
                    ListTile(
                      leading: const Icon(Icons.workspace_premium, color: AppColors.gold),
                      title: Text(AppLocalizations.t(context, 'subscription_premium'), style: const TextStyle(color: Colors.white)),
                      subtitle: Text(
                        AppLocalizations.t(context, 'active_subscriber_days', {'plan': _currentPlan.displayName, 'days': _daysLeft, 'date': _expiryStr}),
                        style: const TextStyle(color: AppColors.success, fontSize: 11),
                      ),
                      trailing: const Icon(Icons.chevron_right, color: AppColors.textHint),
                      onTap: () => _openSubscriptionScreen(),
                    )
                  else
                    ListTile(
                      leading: const Icon(Icons.star, color: AppColors.gold),
                      title: Text(AppLocalizations.t(context, 'subscription_manage'), style: const TextStyle(color: Colors.white)),
                      subtitle: Text(AppLocalizations.t(context, 'upgrade_premium'), style: const TextStyle(color: AppColors.textHint, fontSize: 11)),
                      trailing: const Icon(Icons.chevron_right, color: AppColors.textHint),
                      onTap: () => _openSubscriptionScreen(),
                    ),
                  if (auth.isLoggedIn) ...[
                    const Divider(color: AppColors.border, height: 1),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(12, 12, 12, 4),
                      child: SizedBox(
                        width: double.infinity,
                        child: OutlinedButton.icon(
                          onPressed: () => _showLogoutDialog(context),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: AppColors.error,
                            side: const BorderSide(color: AppColors.error),
                            padding: const EdgeInsets.symmetric(vertical: 14),
                          ),
                          icon: const Icon(Icons.logout, size: 18),
                          label: Text(
                            AppLocalizations.t(context, 'logout'),
                            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
                          ),
                        ),
                      ),
                    ),
                  ],
                  if (auth.isLoggedIn && !auth.isGuest) ...[
                    const Divider(color: AppColors.border, height: 1),
                    ListTile(
                      onTap: _deletingAccount ? null : _startAccountDeletion,
                      leading: const Icon(Icons.delete_forever, color: AppColors.error, size: 20),
                      title: Text(
                        _deleteAccountText('delete_account'),
                        style: const TextStyle(color: AppColors.error, fontWeight: FontWeight.w700),
                      ),
                      subtitle: Text(
                        _deleteAccountText('delete_account_subtitle'),
                        style: const TextStyle(color: AppColors.textHint, fontSize: 11),
                      ),
                      trailing: _deletingAccount
                          ? const SizedBox(
                              width: 18,
                              height: 18,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: AppColors.error,
                              ),
                            )
                          : const Icon(Icons.chevron_right, color: AppColors.textHint),
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 24),
            _buildSectionTitle(AppLocalizations.t(context, 'preferences_section')),
            const SizedBox(height: 8),
            Container(
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  SwitchListTile(
                    title: Row(
                      children: [
                        const Icon(Icons.notifications_active, color: AppColors.primary, size: 20),
                        const SizedBox(width: 12),
                        Text(AppLocalizations.t(context, 'notifications'), style: const TextStyle(color: Colors.white)),
                      ],
                    ),
                    subtitle: Text(
                      _notificationsEnabled
                          ? AppLocalizations.t(context, 'notifications_on_subtitle')
                          : AppLocalizations.t(context, 'notifications_off_subtitle'),
                      style: const TextStyle(color: AppColors.textHint, fontSize: 10),
                    ),
                    value: _notificationsEnabled,
                    onChanged: _toggleNotifications,
                    activeThumbColor: AppColors.primary,
                  ),
                  const Divider(color: AppColors.border, height: 1),
                  ListTile(
                    leading: const Icon(Icons.language, color: AppColors.success, size: 20),
                    title: Text(AppLocalizations.t(context, 'language'), style: const TextStyle(color: Colors.white)),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(currentLangName, style: const TextStyle(color: AppColors.textHint, fontSize: 13)),
                        const SizedBox(width: 4),
                        const Icon(Icons.chevron_right, color: AppColors.textHint),
                      ],
                    ),
                    onTap: _showLanguageDialog,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            _buildSectionTitle(AppLocalizations.t(context, 'about_app_section')),
            const SizedBox(height: 8),
            Container(
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  ListTile(
                    leading: const Icon(Icons.info_outline, color: AppColors.textSecondary, size: 20),
                    title: Text(AppLocalizations.t(context, 'about_app_section'), style: const TextStyle(color: Colors.white)),
                    trailing: const Icon(Icons.chevron_right, color: AppColors.textHint),
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (_) => const AboutScreen()));
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  // ===================== حذف الحساب =====================

  /// نصوص شاشة حذف الحساب.
  /// بيفضّل الترجمة من AppLocalizations، ولو المفتاح لسه مش مضاف هناك
  /// بيرجّع النص الافتراضي المدمج بدل ما يعرض اسم المفتاح.
  String _deleteAccountText(String key) {
    final translated = AppLocalizations.t(context, key);
    if (translated != key) return translated;
    final languageCode = Localizations.localeOf(context).languageCode;
    return _deleteAccountFallbacks[languageCode]?[key] ??
        _deleteAccountFallbacks['en']![key] ??
        key;
  }

  static const Map<String, Map<String, String>> _deleteAccountFallbacks = {
    'ar': {
      'delete_account': 'حذف الحساب',
      'delete_account_subtitle': 'مسح كل بياناتك نهائياً',
      'delete_account_warning_1':
          'هيتم مسح كل بياناتك نهائياً: المفضلة، التحميلات، إعداداتك، وبيانات الاشتراك. الحذف مش ممكن الرجوع فيه.',
      'delete_account_continue': 'متابعة',
      'delete_account_final_title': 'تأكيد أخير',
      'delete_account_warning_2':
          'متأكد؟ دي آخر خطوة. الحساب وكل بياناتك هيتحذفوا فوراً ومش هتقدروا ترجعوهم تاني.',
      'delete_account_confirm': 'حذف نهائي',
      'delete_account_password_title': 'تأكيد كلمة المرور',
      'delete_account_password_message':
          'لأمان حسابك، اكتب كلمة المرور تاني عشان نكمل الحذف.',
      'delete_account_success': 'تم حذف الحساب',
      'delete_account_failed': 'مش قادرين نحذف الحساب دلوقتي. جرّب تاني.',
      'delete_account_google_reauth':
          'حسابك مسجّل بجوجل. اطلع من الحساب وادخل بجوجل تاني، وبعدها جرّب الحذف.',
      'password': 'كلمة المرور',
    },
    'en': {
      'delete_account': 'Delete account',
      'delete_account_subtitle': 'Permanently delete all your data',
      'delete_account_warning_1':
          'All your data will be permanently deleted: favorites, downloads, your settings and subscription data. This cannot be undone.',
      'delete_account_continue': 'Continue',
      'delete_account_final_title': 'Final confirmation',
      'delete_account_warning_2':
          'Are you sure? This is the last step. Your account and all your data will be deleted right away and cannot be restored.',
      'delete_account_confirm': 'Delete permanently',
      'delete_account_password_title': 'Confirm your password',
      'delete_account_password_message':
          'For your security, enter your password again to continue deleting the account.',
      'delete_account_success': 'Account deleted',
      'delete_account_failed': "We couldn't delete the account right now. Please try again.",
      'delete_account_google_reauth':
          'Your account signs in with Google. Sign out, sign in with Google again, then try deleting the account.',
      'password': 'Password',
    },
  };

  Future<void> _startAccountDeletion() async {
    final firstStep = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(
          _deleteAccountText('delete_account'),
          style: const TextStyle(color: AppColors.error, fontWeight: FontWeight.w800),
        ),
        content: Text(
          _deleteAccountText('delete_account_warning_1'),
          style: const TextStyle(color: AppColors.textSecondary),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(
              AppLocalizations.t(context, 'cancel'),
              style: const TextStyle(color: AppColors.textHint),
            ),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.error),
            child: Text(
              _deleteAccountText('delete_account_continue'),
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );

    if (!mounted || firstStep != true) return;

    final secondStep = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(
          _deleteAccountText('delete_account_final_title'),
          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800),
        ),
        content: Text(
          _deleteAccountText('delete_account_warning_2'),
          style: const TextStyle(color: AppColors.textSecondary),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(
              AppLocalizations.t(context, 'cancel'),
              style: const TextStyle(color: AppColors.textHint),
            ),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.error),
            child: Text(
              _deleteAccountText('delete_account_confirm'),
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );

    if (!mounted || secondStep != true) return;

    await _deleteAccount();
  }

  Future<void> _deleteAccount({String? password}) async {
    if (_deletingAccount) return;
    setState(() => _deletingAccount = true);

    AccountDeletionResult result;
    try {
      result = await AccountDeletionService.deleteAccount(password: password);
    } catch (e) {
      // الخدمة نفسها بتمسك أخطاءها، وده احتياط زيادة عشان مفيش كراش
      debugPrint('[Settings] خطأ غير متوقع في حذف الحساب: $e');
      result = AccountDeletionResult.failed(e.toString());
    }

    if (!mounted) return;
    setState(() => _deletingAccount = false);

    if (result.isSuccess) {
      TopNotification.show(
        context,
        _deleteAccountText('delete_account_success'),
        type: NotificationType.success,
      );
      if (!mounted) return;
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (_) => const LoginScreen()),
        (route) => false,
      );
      return;
    }

    if (result.needsPassword) {
      final enteredPassword = await _askPasswordForDeletion();
      if (!mounted) return;
      if (enteredPassword == null || enteredPassword.isEmpty) return;
      await _deleteAccount(password: enteredPassword);
      return;
    }

    TopNotification.show(
      context,
      result.message == 'reauth_needs_google_sign_in'
          ? _deleteAccountText('delete_account_google_reauth')
          : _deleteAccountText('delete_account_failed'),
      type: NotificationType.error,
    );
  }

  Future<String?> _askPasswordForDeletion() async {
    final controller = TextEditingController();
    bool hidePassword = true;

    final enteredPassword = await showDialog<String>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          backgroundColor: AppColors.surface,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: Text(
            _deleteAccountText('delete_account_password_title'),
            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                _deleteAccountText('delete_account_password_message'),
                style: const TextStyle(color: AppColors.textSecondary, fontSize: 13),
              ),
              const SizedBox(height: 14),
              TextField(
                controller: controller,
                obscureText: hidePassword,
                autofocus: true,
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  labelText: _deleteAccountText('password'),
                  labelStyle: const TextStyle(color: AppColors.textHint),
                  suffixIcon: IconButton(
                    onPressed: () => setDialogState(() => hidePassword = !hidePassword),
                    icon: Icon(
                      hidePassword ? Icons.visibility_off : Icons.visibility,
                      color: AppColors.textHint,
                    ),
                  ),
                ),
                onSubmitted: (value) => Navigator.pop(ctx, value),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: Text(
                AppLocalizations.t(context, 'cancel'),
                style: const TextStyle(color: AppColors.textHint),
              ),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pop(ctx, controller.text),
              style: ElevatedButton.styleFrom(backgroundColor: AppColors.error),
              child: Text(
                _deleteAccountText('delete_account_confirm'),
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
            ),
          ],
        ),
      ),
    );

    controller.dispose();
    return enteredPassword;
  }

  Widget _buildSectionTitle(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: Text(
        text,
        style: const TextStyle(color: AppColors.textHint, fontSize: 12, fontWeight: FontWeight.w800),
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(AppLocalizations.t(context, 'logout'), style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800)),
        content: Text(AppLocalizations.t(context, 'logout_confirm'), style: const TextStyle(color: AppColors.textSecondary)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(AppLocalizations.t(context, 'cancel'), style: const TextStyle(color: AppColors.textHint)),
          ),
          ElevatedButton(
            onPressed: () async {
              Navigator.pop(ctx);
              await context.read<AuthProvider>().signOut();
              if (!context.mounted) return;
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => const LoginScreen()),
                (route) => false,
              );
            },
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.error),
            child: Text(AppLocalizations.t(context, 'exit'), style: const TextStyle(fontWeight: FontWeight.w700)),
          ),
        ],
      ),
    );
  }
}
