import 'package:almohandez_app/generated/l10n.dart';
import 'package:flutter/widgets.dart';

abstract final class Validators {
  static String? required(String? value, {String field = 'هذا الحقل'}) {
    if (value == null || value.trim().isEmpty) return '$field مطلوب';
    return null;
  }

  static String? email(String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) return 'البريد الإلكتروني مطلوب';
    final regex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
    return regex.hasMatch(v) ? null : S.current.writeCorrectEmail;
  }

  // Egyptian mobile numbers: 010 / 011 / 012 / 015 + 8 digits
  static String? phone(String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) return 'رقم الهاتف مطلوب';
    return RegExp(r'^01[0125][0-9]{8}$').hasMatch(v)
        ? null
        : 'اكتب رقم موبايل مصري صحيح';
  }

  static String? password(String? value) {
    final v = value ?? '';
    if (v.isEmpty) return 'كلمة السر مطلوبة';
    if (v.length < 8) return 'كلمة السر لا تقل عن 8 أحرف';
    return null;
  }

  static FormFieldValidator<String> confirmPassword(
    TextEditingController original,
  ) {
    return (value) {
      if (value == null || value.isEmpty) return 'تأكيد كلمة السر مطلوب';
      return value == original.text ? null : 'كلمتا السر غير متطابقتين';
    };
  }
}
