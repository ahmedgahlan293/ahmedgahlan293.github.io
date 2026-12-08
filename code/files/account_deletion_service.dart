import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

/// نتيجة محاولة حذف الحساب
enum AccountDeletionStatus {
  /// البيانات اتمسحت والحساب اتحذف
  success,

  /// Firebase رفض الحذف لأن آخر تسجيل دخول قديم — محتاجين الباسورد
  requiresPassword,

  /// فشل الحذف
  failed,
}

class AccountDeletionResult {
  final AccountDeletionStatus status;
  final String? message;

  const AccountDeletionResult(this.status, [this.message]);

  const AccountDeletionResult.success()
      : this(AccountDeletionStatus.success);

  const AccountDeletionResult.requiresPassword()
      : this(AccountDeletionStatus.requiresPassword);

  const AccountDeletionResult.failed(String message)
      : this(AccountDeletionStatus.failed, message);

  bool get isSuccess => status == AccountDeletionStatus.success;
  bool get needsPassword => status == AccountDeletionStatus.requiresPassword;
  bool get isFailure => status == AccountDeletionStatus.failed;
}

/// حذف حساب المستخدم بالكامل:
/// 1) يمسح بياناته من Firestore: مستند users/{uid} والمجموعات الفرعية
///    المعروفة تحته (المفضلة والتحميلات).
/// 2) يمسح حساب Firebase Auth.
/// 3) لو Firebase طلب تسجيل دخول حديث (requires-recent-login) بيرجّع
///    requiresPassword، وبعد ما الواجهة تاخد الباسورد بيعيد التحقق ويحاول تاني.
class AccountDeletionService {
  AccountDeletionService._();

  static final FirebaseAuth _auth = FirebaseAuth.instance;
  static final FirebaseFirestore _db = FirebaseFirestore.instance;

  /// المجموعات الفرعية المعروفة تحت users/{uid}
  static const List<String> _knownSubcollections = <String>[
    'favorites',
    'downloads',
  ];

  /// عدد المستندات في كل دفعة حذف
  static const int _batchLimit = 400;

  static const String _googleReauthNeeded = 'reauth_needs_google_sign_in';
  static const String _noCurrentUser = 'no_current_user';

  /// [password] بتتبعت في المحاولة التانية بس، بعد ما Firebase يطلب
  /// تسجيل دخول حديث.
  static Future<AccountDeletionResult> deleteAccount({String? password}) async {
    final user = _auth.currentUser;
    if (user == null) {
      return const AccountDeletionResult.failed(_noCurrentUser);
    }

    // 1) بيانات Firestore الأول
    try {
      await _deleteUserData(user.uid);
    } catch (e) {
      debugPrint('[AccountDeletion] فشل مسح بيانات المستخدم: $e');
      return AccountDeletionResult.failed(_describe(e));
    }

    // 2) حساب Firebase Auth
    final authFailure = await _deleteAuthUser(user, password);
    if (authFailure != null) return authFailure;

    return const AccountDeletionResult.success();
  }

  /// بيرجّع null لو الحساب اتحذف، أو نتيجة واضحة لو محتاج باسورد / فشل.
  static Future<AccountDeletionResult?> _deleteAuthUser(
    User user,
    String? password,
  ) async {
    try {
      await user.delete();
      return null;
    } on FirebaseAuthException catch (e) {
      if (e.code != 'requires-recent-login') {
        debugPrint('[AccountDeletion] فشل حذف الحساب: $e');
        return AccountDeletionResult.failed(_describe(e));
      }
    } catch (e) {
      debugPrint('[AccountDeletion] فشل حذف الحساب: $e');
      return AccountDeletionResult.failed(_describe(e));
    }

    // Firebase محتاج تسجيل دخول حديث
    if (password == null || password.isEmpty) {
      return const AccountDeletionResult.requiresPassword();
    }

    final email = user.email;
    final hasPasswordProvider = user.providerData
        .any((provider) => provider.providerId == 'password');
    if (email == null || !hasPasswordProvider) {
      // الحساب مسجّل بجوجل — الباسورد مش هينفع، لازم يعمل دخول بجوجل تاني
      return const AccountDeletionResult.failed(_googleReauthNeeded);
    }

    // إعادة التحقق بالباسورد
    try {
      final credential = EmailAuthProvider.credential(
        email: email,
        password: password,
      );
      await user.reauthenticateWithCredential(credential);
    } on FirebaseAuthException catch (e) {
      debugPrint('[AccountDeletion] فشل إعادة التحقق: $e');
      return AccountDeletionResult.failed(_describe(e));
    } catch (e) {
      debugPrint('[AccountDeletion] فشل إعادة التحقق: $e');
      return AccountDeletionResult.failed(_describe(e));
    }

    // محاولة الحذف تاني بعد إعادة التحقق
    try {
      await user.delete();
      return null;
    } on FirebaseAuthException catch (e) {
      debugPrint('[AccountDeletion] فشل حذف الحساب بعد إعادة التحقق: $e');
      return AccountDeletionResult.failed(_describe(e));
    } catch (e) {
      debugPrint('[AccountDeletion] فشل حذف الحساب بعد إعادة التحقق: $e');
      return AccountDeletionResult.failed(_describe(e));
    }
  }

  /// يمسح مستند المستخدم والمجموعات الفرعية المعروفة اللي تحته في Firestore.
  /// ملاحظة: المجموعات الفرعية بتتمسح بالاسم (favorites, downloads) —
  /// مفيش أي اعتماد على سرد المجموعات الفرعية.
  static Future<void> _deleteUserData(String uid) async {
    final userDoc = _db.collection('users').doc(uid);

    for (final name in _knownSubcollections) {
      await _deleteCollection(userDoc.collection(name));
    }

    // مستند المستخدم نفسه (لو مش موجود أصلاً الحذف بينجح عادي)
    await userDoc.delete();
  }

  /// يمسح مجموعة كاملة بدفعات من غير ما يحمّل كل المستندات مرة واحدة.
  static Future<void> _deleteCollection(
    CollectionReference<Map<String, dynamic>> collection,
  ) async {
    while (true) {
      final snapshot = await collection.limit(_batchLimit).get();
      if (snapshot.docs.isEmpty) return;

      final batch = _db.batch();
      for (final doc in snapshot.docs) {
        batch.delete(doc.reference);
      }
      await batch.commit();

      if (snapshot.docs.length < _batchLimit) return;
    }
  }

  static String _describe(Object error) {
    if (error is FirebaseAuthException) {
      return '${error.code}: ${error.message ?? ''}'.trim();
    }
    return error.toString();
  }
}
