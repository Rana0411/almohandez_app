import 'package:almohandez_app/core/app_validator.dart';
import 'package:almohandez_app/core/theme/app_dimens.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:almohandez_app/core/theme/theme_extensions.dart';

class AppTextField extends StatefulWidget {
  const AppTextField({
    super.key,
    this.controller,
    this.label,
    this.hint,
    this.prefixIcon,
    this.keyboardType,
    this.textInputAction,
    this.validator,
    this.onChanged,
    this.onSubmitted,
    this.focusNode,
    this.inputFormatters,
    this.autofillHints,
    this.maxLines = 1,
    this.maxLength,
    this.enabled = true,
    this.isPassword = false,
    this.forceLtr = false,
  });

  final TextEditingController? controller;
  final String? label;
  final String? hint;
  final IconData? prefixIcon;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final FormFieldValidator<String>? validator;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final FocusNode? focusNode;
  final List<TextInputFormatter>? inputFormatters;
  final Iterable<String>? autofillHints;
  final int maxLines;
  final int? maxLength;
  final bool enabled;
  final bool isPassword;

  /// Latin content (email, phone, password) is typed left-to-right,
  /// but stays right-aligned to match the RTL layout.
  final bool forceLtr;

  // ---- Ready-made variants ----

  factory AppTextField.name({
    Key? key,
    TextEditingController? controller,
    TextInputAction? textInputAction,
    FocusNode? focusNode,
    FormFieldValidator<String>? validator,
  }) => AppTextField(
    key: key,
    controller: controller,
    focusNode: focusNode,
    label: 'الاسم الكامل',
    hint: 'اكتب اسمك الكامل',
    prefixIcon: Icons.person_outline,
    keyboardType: TextInputType.name,
    textInputAction: textInputAction ?? TextInputAction.next,
    autofillHints: const [AutofillHints.name],
    validator: validator ?? (v) => Validators.required(v, field: 'الاسم'),
  );

  factory AppTextField.email({
    Key? key,
    TextEditingController? controller,
    TextInputAction? textInputAction,
    FocusNode? focusNode,
    FormFieldValidator<String>? validator,
    ValueChanged<String>? onSubmitted,
  }) => AppTextField(
    key: key,
    controller: controller,
    focusNode: focusNode,
    label: 'البريد الإلكتروني',
    hint: 'name@example.com',
    prefixIcon: Icons.mail_outline,
    keyboardType: TextInputType.emailAddress,
    textInputAction: textInputAction ?? TextInputAction.next,
    autofillHints: const [AutofillHints.email],
    forceLtr: true,
    onSubmitted: onSubmitted,
    inputFormatters: [FilteringTextInputFormatter.deny(RegExp(r'\s'))],
    validator: validator ?? Validators.email,
  );

  factory AppTextField.phone({
    Key? key,
    TextEditingController? controller,
    TextInputAction? textInputAction,
    FocusNode? focusNode,
    FormFieldValidator<String>? validator,
  }) => AppTextField(
    key: key,
    controller: controller,
    focusNode: focusNode,
    label: 'رقم الهاتف',
    hint: '01xxxxxxxxx',
    prefixIcon: Icons.phone_outlined,
    keyboardType: TextInputType.phone,
    textInputAction: textInputAction ?? TextInputAction.next,
    autofillHints: const [AutofillHints.telephoneNumber],
    forceLtr: true,
    maxLength: 11,
    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
    validator: validator ?? Validators.phone,
  );

  factory AppTextField.password({
    Key? key,
    TextEditingController? controller,
    String label = 'كلمة السر',
    String hint = 'اكتب كلمة السر',
    TextInputAction? textInputAction,
    FocusNode? focusNode,
    FormFieldValidator<String>? validator,
    bool isNewPassword = false,
    ValueChanged<String>? onSubmitted,
  }) => AppTextField(
    key: key,
    controller: controller,
    focusNode: focusNode,
    label: label,
    hint: hint,
    prefixIcon: Icons.lock_outline,
    isPassword: true,
    forceLtr: true,
    keyboardType: TextInputType.visiblePassword,
    textInputAction: textInputAction ?? TextInputAction.done,
    autofillHints: [
      isNewPassword ? AutofillHints.newPassword : AutofillHints.password,
    ],
    onSubmitted: onSubmitted,
    validator: validator ?? Validators.password,
  );

  @override
  State<AppTextField> createState() => _AppTextFieldState();
}

class _AppTextFieldState extends State<AppTextField> {
  late bool _obscure = widget.isPassword;

  @override
  Widget build(BuildContext context) {
    final field = TextFormField(
      controller: widget.controller,
      focusNode: widget.focusNode,
      enabled: widget.enabled,
      obscureText: _obscure,
      keyboardType: widget.keyboardType,
      textInputAction: widget.textInputAction,
      validator: widget.validator,
      onChanged: widget.onChanged,
      onFieldSubmitted: widget.onSubmitted,
      inputFormatters: widget.inputFormatters,
      autofillHints: widget.autofillHints,
      maxLines: widget.isPassword ? 1 : widget.maxLines,
      maxLength: widget.maxLength,
      autocorrect: !widget.isPassword,
      enableSuggestions: !widget.isPassword,
      textDirection: widget.forceLtr ? TextDirection.ltr : null,
      textAlign: widget.forceLtr ? TextAlign.right : TextAlign.start,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      style: context.text.bodyLarge,
      decoration: InputDecoration(
        hintText: widget.hint,
        counterText: '', // hide the maxLength counter
        prefixIcon: widget.prefixIcon == null
            ? null
            : Icon(widget.prefixIcon, size: 20),
        suffixIcon: widget.isPassword
            ? IconButton(
                tooltip: _obscure ? 'إظهار كلمة السر' : 'إخفاء كلمة السر',
                icon: Icon(
                  _obscure
                      ? Icons.visibility_off_outlined
                      : Icons.visibility_outlined,
                  size: 20,
                ),
                onPressed: () => setState(() => _obscure = !_obscure),
              )
            : null,
      ),
    );

    if (widget.label == null) return field;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start, // = right in RTL
      children: [
        Text(
          widget.label!,
          style: context.text.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: AppSpacing.sm),
        field,
      ],
    );
  }
}
