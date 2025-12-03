import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sacco_admin/core/size_config.dart';

class AppTextFields extends StatefulWidget {
  final TextInputType? keyboard;
  final TextEditingController? controller;
  final String? hintText;
  final String? label;
  final bool isObscure;
  final bool enabled;
  final bool isHint;
  final bool autocorrect;
  final bool multiline;
  final Widget? suffix;
  final Widget? prefix;
  final int? maxLength;
  final int? maxLines;
  final int? minLines;
  final FocusNode? focusNode;
  final FormFieldValidator<String>? validator;
  final bool autoFocus;
  final TextStyle? textFieldStyle;
  final TextStyle? hintTextStyle;
  final InputBorder? border;
  final InputBorder? focusedBorder;
  final InputBorder? enabledborder;
  final List<TextInputFormatter>? inputFormatters;

  final ValueChanged<String>? onChanged;
  final VoidCallback? onEditingComplete;

  final ValueChanged<String>? onSubmitted;
  final EdgeInsetsGeometry padding;

  const AppTextFields({
    this.keyboard,
    this.maxLength,
    this.textFieldStyle,
    this.label,
    this.hintTextStyle,
    this.suffix,
    this.validator,
    this.autoFocus = false,
    this.inputFormatters,
    this.isObscure = false,
    this.multiline = false,
    this.enabled = true,
    this.autocorrect = true,
    this.hintText,
    this.controller,
    this.maxLines,
    this.minLines,
    this.onChanged,
    this.onEditingComplete,
    this.onSubmitted,
    this.focusNode,
    this.padding = const EdgeInsets.all(8),
    this.border,
    this.prefix,
    this.focusedBorder,
    this.enabledborder,
    this.isHint = true,
  });

  @override
  _AppTextFieldsState createState() => _AppTextFieldsState();
}

class _AppTextFieldsState extends State<AppTextFields> {
  @override
  Widget build(BuildContext context) {
    final _sc = SizeConfig(context: context);

    return TextFormField(
      controller: widget.controller,
      autofocus: widget.autoFocus,
      obscureText: widget.isObscure,
      onChanged: widget.onChanged,
      focusNode: widget.focusNode,
      validator: widget.validator,
      style: widget.textFieldStyle ??
          Theme.of(context)
              .textTheme
              .bodyLarge
              ?.copyWith(fontSize: _sc.heightScaledSize(16)),
      textAlignVertical: TextAlignVertical.top,
      obscuringCharacter: '●',
      keyboardType: widget.keyboard,
      maxLength: widget.maxLength,
      minLines: widget.multiline ? null : 1,
      /** widget.minLines**/
      maxLines: widget.multiline ? null : 1,
      /** widget.maxLines**/
      expands: widget.multiline,
      // onSubmitted: widget.onSubmitted,
      onEditingComplete: widget.onEditingComplete,
      // buildCounter: (context, {currentLength, isFocused, maxLength}) => null,
      inputFormatters: widget.inputFormatters ??
          (widget.keyboard == TextInputType.number
              ? [FilteringTextInputFormatter.digitsOnly]
              : []),
      enabled: widget.enabled,
      autocorrect: widget.autocorrect,

      decoration: InputDecoration(
        hintText: widget.hintText,
        suffixIcon: widget.suffix,
        prefixIcon: widget.prefix,
        contentPadding: widget.padding,
        prefixIconConstraints: BoxConstraints(
          maxHeight: _sc.heightScaledSize(50),
          maxWidth: _sc.heightScaledSize(50),
        ),
        suffixIconConstraints: BoxConstraints(
          maxHeight: _sc.heightScaledSize(50),
          maxWidth: _sc.heightScaledSize(50),
        ),
        labelText: widget.label,
        // labelStyle: widget.hintTextStyle,
        hintStyle: widget.hintTextStyle ??
            Theme.of(context)
                .textTheme
                .titleMedium
                ?.copyWith(fontSize: _sc.heightScaledSize(16)),
        fillColor: Colors.transparent,

        filled: true,
        border: widget.border ?? InputBorder.none,
        focusedBorder: widget.focusedBorder ?? InputBorder.none,
        enabledBorder: widget.enabledborder ?? InputBorder.none,
        errorBorder: InputBorder.none,
        disabledBorder: widget.enabledborder ?? InputBorder.none,
      ),
    );
  }
}