# قواعد R8 لبناء الـ release.
# Flutter بيضيف الملف ده لوحده لبناء الـ release لما يكون موجود في android/app/،
# فمش محتاجين نلمس build.gradle.kts.

# ١) Room و WorkManager: الكلاسات دي بتتبني بالاسم وقت التشغيل.
-keep class androidx.room.RoomDatabase { *; }
-keep class androidx.room.RoomDatabase_Impl { *; }
-keep class androidx.work.impl.WorkDatabase { *; }
-keep class androidx.work.impl.WorkDatabase_Impl { *; }

# ٢) شبكة أمان لـ shared_preferences: بيتكلم مع كود Kotlin عبر JNI،
# وR8 بيعيد تسمية كلاسات الكوتلن دي فبيدوّر عليها بالاسم ويلاقيها متغير.
# (النسخ الحديثة من shared_preferences_android وjni بقت بتحط القواعد دي بنفسها،
# فوجودها هنا مش بيضر، وبنتأكد إنها موجودة مهما كانت نسخة الحزمة.)
-keep class kotlin.Unit { *; }
-keep class kotlin.Result { *; }
-keep class kotlin.Result$Failure { *; }
-keep class kotlin.coroutines.Continuation { *; }
-keep class kotlin.coroutines.intrinsics.CoroutineSingletons { *; }
-keep class kotlin.coroutines.intrinsics.IntrinsicsKt { *; }
