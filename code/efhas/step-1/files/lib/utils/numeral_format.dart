/// تحويل الأرقام حسب إعداد «الأرقام» في صفحة الإعدادات.
/// عربي-هندي (١٢٣) أو إنجليزي (123)، بشكل مستقل عن لغة الواجهة.
class NumeralFormat {
  const NumeralFormat({required this.arabicIndic});

  final bool arabicIndic;

  static const List<String> _arabicDigits = <String>[
    '٠',
    '١',
    '٢',
    '٣',
    '٤',
    '٥',
    '٦',
    '٧',
    '٨',
    '٩',
  ];

  /// يحوّل أي رقم مكتوب بالإنجليزي جوه نص للشكل المطلوب.
  String digits(String input) {
    if (!arabicIndic) return input;
    final StringBuffer buffer = StringBuffer();
    for (final int codeUnit in input.codeUnits) {
      if (codeUnit >= 0x30 && codeUnit <= 0x39) {
        buffer.write(_arabicDigits[codeUnit - 0x30]);
      } else {
        buffer.writeCharCode(codeUnit);
      }
    }
    return buffer.toString();
  }

  String number(int value) => digits(value.toString());

  /// وقت بصيغة ١٢ ساعة زي «٩:٣٨ م» أو «9:38 PM».
  String clock(DateTime time, {required bool isArabic}) {
    final int hour24 = time.hour;
    final int hour12 = hour24 % 12 == 0 ? 12 : hour24 % 12;
    final String minutes = time.minute.toString().padLeft(2, '0');
    final String suffix = isArabic
        ? (hour24 < 12 ? 'ص' : 'م')
        : (hour24 < 12 ? 'AM' : 'PM');
    return '${digits(hour12.toString())}:${digits(minutes)} $suffix';
  }
}
