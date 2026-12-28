import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../l10n/tr.dart';
import '../theme/app_metrics.dart';
import '../theme/app_theme.dart';
import '../utils/formatters.dart';

class AppTextField extends StatelessWidget {
  const AppTextField({
    this.controller,
    this.initialValue,
    this.label,
    this.hint,
    this.helper,
    this.icon,
    this.suffix,
    this.maxLines = 1,
    this.maxLength,
    this.keyboardType,
    this.inputFormatters,
    this.validator,
    this.onChanged,
    this.onSubmitted,
    this.autofocus = false,
    this.focusNode,
    super.key,
  });

  /// Numeric input accepting a decimal comma, with range validation.
  factory AppTextField.number({
    TextEditingController? controller,
    String? label,
    String? hint,
    String? unit,
    double min = 0,
    double max = 100000,
    bool required = false,
    bool decimal = true,
    ValueChanged<String>? onChanged,
    Key? key,
  }) =>
      AppTextField(
        key: key,
        controller: controller,
        label: label,
        hint: hint,
        suffix: unit == null ? null : _Unit(unit),
        keyboardType: TextInputType.numberWithOptions(decimal: decimal),
        inputFormatters: [
          FilteringTextInputFormatter.allow(RegExp(decimal ? '[0-9.,]' : '[0-9]')),
        ],
        onChanged: onChanged,
        validator: (text) {
          final raw = text?.trim() ?? '';
          if (raw.isEmpty) return required ? tr('Zadaj hodnotu.') : null;
          final value = parseDecimal(raw);
          if (value == null) return tr('Zadaj platné číslo.');
          if (value < min || value > max) {
            return tr('Zadaj hodnotu od {a} do {b}.', {
              'a': Fmt.number(min),
              'b': Fmt.number(max),
            });
          }
          return null;
        },
      );

  final TextEditingController? controller;
  final String? initialValue;
  final String? label;
  final String? hint;
  final String? helper;
  final IconData? icon;
  final Widget? suffix;
  final int maxLines;
  final int? maxLength;
  final TextInputType? keyboardType;
  final List<TextInputFormatter>? inputFormatters;
  final FormFieldValidator<String>? validator;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final bool autofocus;
  final FocusNode? focusNode;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    OutlineInputBorder border(Color color, [double width = 1.5]) => OutlineInputBorder(
          borderRadius: BorderRadius.circular(Radii.m),
          borderSide: BorderSide(color: color, width: width),
        );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (label != null) ...[
          ExcludeSemantics(child: FieldLabel(label!)),
        ],
        Semantics(
          label: label,
          child: TextFormField(
            controller: controller,
            initialValue: initialValue,
            focusNode: focusNode,
            autofocus: autofocus,
            maxLines: maxLines,
            minLines: maxLines > 1 ? 2 : 1,
            maxLength: maxLength,
            keyboardType: keyboardType ?? (maxLines > 1 ? TextInputType.multiline : null),
            inputFormatters: inputFormatters,
            validator: validator,
            onChanged: onChanged,
            onFieldSubmitted: onSubmitted,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            style: context.text.body,
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: context.text.body.copyWith(color: c.label3),
              helperText: helper,
              helperStyle: context.text.footnote,
              helperMaxLines: 3,
              errorStyle: context.text.footnote.copyWith(color: c.danger),
              errorMaxLines: 3,
              counterText: '',
              isDense: true,
              filled: true,
              fillColor: c.fill,
              hoverColor: Colors.transparent,
              prefixIcon: icon == null ? null : Icon(icon, size: 18, color: c.label3),
              prefixIconConstraints: const BoxConstraints(minWidth: 40),
              suffixIcon: suffix,
              suffixIconConstraints: const BoxConstraints(minHeight: 40),
              contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
              border: border(Colors.transparent),
              enabledBorder: border(Colors.transparent),
              focusedBorder: border(c.accent),
              errorBorder: border(c.danger.withValues(alpha: 0.6)),
              focusedErrorBorder: border(c.danger),
            ),
          ),
        ),
      ],
    );
  }
}

class _Unit extends StatelessWidget {
  const _Unit(this.unit);

  final String unit;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(right: 14),
        child: Center(
          widthFactor: 1,
          heightFactor: 1,
          child: Text(unit, style: context.text.subhead),
        ),
      );
}

class FieldLabel extends StatelessWidget {
  const FieldLabel(this.text, {this.trailing, super.key});

  final String text;
  final String? trailing;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(left: 2, bottom: 6),
        child: Row(
          children: [
            Expanded(
              child: Text(
                text,
                style: context.text.footnote.copyWith(fontWeight: FontWeight.w600),
              ),
            ),
            if (trailing != null) Text(trailing!, style: context.text.footnote),
          ],
        ),
      );
}

/// Search box with a clear button.
class AppSearchField extends StatefulWidget {
  const AppSearchField({
    required this.hint,
    required this.onChanged,
    this.autofocus = false,
    super.key,
  });

  final String hint;
  final ValueChanged<String> onChanged;
  final bool autofocus;

  @override
  State<AppSearchField> createState() => _AppSearchFieldState();
}

class _AppSearchFieldState extends State<AppSearchField> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(
        listenable: _controller,
        builder: (context, _) => AppTextField(
          controller: _controller,
          hint: widget.hint,
          icon: Icons.search_rounded,
          autofocus: widget.autofocus,
          onChanged: widget.onChanged,
          suffix: _controller.text.isEmpty
              ? null
              : IconButton(
                  tooltip: tr('Vymazať hľadanie'),
                  icon: Icon(Icons.cancel_rounded, size: 18, color: context.colors.label3),
                  onPressed: () {
                    _controller.clear();
                    widget.onChanged('');
                  },
                ),
        ),
      );
}
