// ignore_for_file: avoid_positional_boolean_parameters

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sacco_admin/core/presentation/widgets/inputs/app_textfields.dart';
import 'package:sacco_admin/core/size_config.dart';


class AppTextFieldWithBorder extends StatefulWidget {
  final TextEditingController? controller;
  final String? label;
  final String? hint;
  final Widget? suffix;
  final Widget? prefix;
  final bool enabled;
  final bool showDisabledColor;
  final bool hasRadius;
  final bool hasTopBorder;
  final bool hasBottomBorder;
  final bool isPasswordField;
  final bool multiline;
  final int? maxLength;
  final bool autocorrect;
  final InputBorder? border;
  final TextInputType keyboardType;
  final TextCapitalization textCapitalization;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onEditingComplete;
  final List<TextInputFormatter>? inputFormatters;
  final int? maxLines;
  final int? minLines;
  final BoxDecoration? decoration;

  final TextStyle? textFieldStyle;

  final bool autoFocus;
  final Function(bool hasFocus)? onFocusChanged;

  final ValueChanged<String>? onSubmitted;
  final EdgeInsetsGeometry? padding;

  const AppTextFieldWithBorder({
    Key? key,
    this.label,
    this.enabled = true,
    this.autoFocus = false,
    this.showDisabledColor = true,
    this.maxLength,
    this.textFieldStyle,
    this.prefix,
    this.autocorrect = true,
    this.hasRadius = false,
    this.hasTopBorder = false,
    this.multiline = false,
    this.hasBottomBorder = true,
    this.isPasswordField = false,
    this.onChanged,
    this.suffix,
    this.maxLines,
    this.minLines,
    this.inputFormatters,
    this.keyboardType = TextInputType.text,
    this.textCapitalization = TextCapitalization.sentences,
    this.controller,
    this.onEditingComplete,
    this.onSubmitted,
    this.decoration,
    this.onFocusChanged,
    this.padding,
    this.border,
    this.hint,
  });

  @override
  _AppTextFieldWithBorderState createState() => _AppTextFieldWithBorderState();
}

class _AppTextFieldWithBorderState extends State<AppTextFieldWithBorder> {
  final _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();

    _focusNode.addListener(() {
      widget.onFocusChanged?.call(_focusNode.hasFocus);
    });
  }

  @override
  Widget build(BuildContext context) {
    const _border = BorderSide(
      color: Colors.black12, //                   <--- border color
      width: 1.0,
    );

    final _sc = SizeConfig(context: context);

    return Container(
      height: _sc.heightScaledSize(60),
      decoration: !widget.hasRadius
          ? widget.decoration ??
              BoxDecoration(
                border: Border(
                  bottom: widget.hasBottomBorder
                      ? _border
                      : const BorderSide(color: Colors.transparent),
                  top: widget.hasTopBorder
                      ? _border
                      : const BorderSide(color: Colors.transparent),
                ),
                color: (widget.enabled || !widget.showDisabledColor)
                    ? Colors.white
                    : Colors.black,
              )
          : widget.decoration ??
              const BoxDecoration(
                /// NOTE We don't need borders here, check on the usage
                /// From the onboarding screens fields
                borderRadius: BorderRadius.all(Radius.circular(5)),

                // border: const Border.fromBorderSide(_border),
                // color: widget.enabled ? Colors.white : AppColors.superGrey,
              ),
      // height: 30,
      child: Padding(
        padding: EdgeInsets.only(
          left: _sc.heightScaledSize(12),
          right: _sc.heightScaledSize(12),
          // top: _sc.heightScaledSize(6),
          // bottom: _sc.heightScaledSize(6),
        ),
        child: AppTextFields(
          enabled: widget.enabled,
          textFieldStyle: widget.textFieldStyle,
          autoFocus: widget.autoFocus,
          prefix: widget.prefix,
          isObscure: widget.isPasswordField,
          multiline: widget.multiline,
          maxLines: widget.maxLines,
          minLines: widget.minLines,
          keyboard: widget.keyboardType,
          focusNode: _focusNode,
          autocorrect: widget.autocorrect,
          maxLength: widget.maxLength,
          controller: widget.controller,
          hintText: widget.hint,
          label: widget.label,
          border: widget.border,
          isHint: false,
          onEditingComplete: widget.onEditingComplete,
          suffix: widget.suffix,
          inputFormatters: widget.inputFormatters,
          onChanged: widget.onChanged,
          onSubmitted: widget.onSubmitted,
          padding: widget.padding ?? const EdgeInsets.all(8),
        ),
      ),
    );
  }
}