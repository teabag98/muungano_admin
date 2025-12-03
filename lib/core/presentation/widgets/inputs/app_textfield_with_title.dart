import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sacco_admin/core/size_config.dart';
import 'package:sacco_admin/core/utilities/colors.dart';
import 'package:sizer/sizer.dart';

class AppTextFieldWithTitle extends StatelessWidget {
  final TextStyle? textStyle;
  final TextStyle? hintTextStyle;
  final TextStyle? labelStyle;
  final TextStyle? titleStyle;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final String? hintText;
  final String? labelText;
  final String? title;
  final bool obscured;
  final bool hasPrefixIcon;
  final bool hasSuffixIcon;
  final bool hasTitle;
  final bool hasTitleIcon;
  final bool enabled;
  final bool readOnly;
  final bool isRequired;
  final Widget? titleIcon;
  final TextInputType? textInputType;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onEditingComplete;
  final Function(PointerDownEvent event)? onTapOutside;
  final FormFieldValidator<String>? validator;
  final List<TextInputFormatter>? inputFormatters;
  final InputBorder? border;
  final InputBorder? enabledBorder;
  final InputBorder focusedBorder;
  final double? width;
  final double? height;
  final EdgeInsetsGeometry contentPadding;
  final EdgeInsetsGeometry? textFormFieldMargin;
  final TextEditingController? controller;
  final int minLines;
  final Color? fillColor;
  final bool? filled;
  final bool hasDropdown;
  final List<String>? dropdownItems;
  final String? selectedDropdownValue;
  final ValueChanged<String?>? onDropdownChanged;
  final bool numbersOnly;
  final bool allowSpace;
  final bool allowOnlyLettersNumbersAndSlash;

  const AppTextFieldWithTitle({
    this.prefixIcon,
    this.suffixIcon,
    this.textStyle,
    this.hintTextStyle,
    this.labelStyle,
    this.titleStyle,
    this.titleIcon,
    this.hasTitleIcon = false,
    this.title,
    this.contentPadding = const EdgeInsets.all(20),
    this.textFormFieldMargin,
    this.hasTitle = false,
    this.isRequired = false,
    this.border,
    this.focusedBorder = const OutlineInputBorder(
      borderSide: BorderSide(
        color: Colors.green,
        width: 1.2,
        style: BorderStyle.solid,
      ),
    ),
    this.enabledBorder,
    this.hintText,
    this.labelText,
    this.hasPrefixIcon = false,
    this.hasSuffixIcon = false,
    this.obscured = false,
    this.textInputType,
    this.onChanged,
    this.onTapOutside,
    this.validator,
    this.inputFormatters,
    this.width,
    this.height,
    this.onEditingComplete,
    this.controller,
    this.minLines = 1,
    this.enabled = true,
    this.readOnly = false,
    this.fillColor,
    this.filled,
    this.hasDropdown = false,
    this.dropdownItems,
    this.selectedDropdownValue,
    this.onDropdownChanged,
    this.numbersOnly = false,
    this.allowSpace = true,
    this.allowOnlyLettersNumbersAndSlash = false,
  });

  @override
  Widget build(BuildContext context) {
    final sc = SizeConfig(context: context);
    final effectiveKeyboardType = allowOnlyLettersNumbersAndSlash
        ? TextInputType.text
        : (numbersOnly ? TextInputType.number : textInputType);

    final List<TextInputFormatter> effectiveInputFormatters = [];

    if (allowOnlyLettersNumbersAndSlash) {
      effectiveInputFormatters.add(
        FilteringTextInputFormatter.allow(RegExp('[a-zA-Z0-9/]')),
      );
    } else {
      if (!allowSpace) {
        effectiveInputFormatters.add(
          FilteringTextInputFormatter.deny(RegExp(r'\s')),
        );
      }

      effectiveInputFormatters.add(
        TextInputFormatter.withFunction((oldValue, newValue) {
          if (newValue.text.trim().isEmpty && newValue.text.isNotEmpty) {
            return oldValue;
          }
          return newValue;
        }),
      );

      if (numbersOnly) {
        effectiveInputFormatters.add(
          TextInputFormatter.withFunction((oldValue, newValue) {
            final text = newValue.text;

            // Allow only digits and a single decimal point
            if (RegExp(r'^\d*\.?\d*$').hasMatch(text)) {
              return newValue;
            }
            return oldValue;
          }),
        );
      }

      if (inputFormatters != null) {
        effectiveInputFormatters.addAll(inputFormatters!);
      }
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          children: <Widget>[
            hasTitleIcon ? titleIcon ?? const UnconstrainedBox() : Container(),
            hasTitle
                ? RichText(
                    text: TextSpan(
                      text: title!,
                      style: titleStyle ??
                          sc.body1Theme.copyWith(
                              color: Colors.black, fontSize: 13),
                      children: [
                        TextSpan(
                          text: isRequired ? " *" : "",
                          style: sc.body1Theme.copyWith(
                            color: Colors.red,
                          ),
                        ),
                      ],
                    ),
                  )
                : Container(),
          ],
        ),
        hasTitle
            ? SizedBox(
                height: 0.5.h,
              )
            : Container(),
        Container(
          width: width,
          height: height,
          margin: textFormFieldMargin,
          child: TextFormField(
            readOnly: readOnly,
            style: textStyle,
            controller: controller,
            keyboardType: effectiveKeyboardType,
            onEditingComplete: onEditingComplete,
            onChanged: onChanged,
            onTapOutside: onTapOutside,
            validator: validator,
            enabled: enabled,
            minLines: minLines,
            maxLines: obscured ? 1 : minLines + 1,
            inputFormatters: effectiveInputFormatters,
            textAlignVertical: TextAlignVertical.center,
            obscureText: obscured,
            decoration: InputDecoration(
              contentPadding: contentPadding,
              labelText: labelText,
              labelStyle: labelStyle ??
                  sc.body1Theme.copyWith(color: Colors.grey),
              border: border ??
                  const OutlineInputBorder(
                    borderSide: BorderSide(
                      width: 0.75,
                      style: BorderStyle.solid,
                      color: Colors.grey,
                    ),
                  ),
              enabledBorder: enabledBorder ??
                  OutlineInputBorder(
                    borderRadius: const BorderRadius.all(Radius.circular(10)),
                    borderSide: BorderSide(
                      width: 0.75,
                      style: BorderStyle.solid,
                      color: Colors.grey.shade300,
                    ),
                  ),
              focusedBorder: focusedBorder,
              prefixIcon: hasPrefixIcon ? prefixIcon : null,
              suffixIcon: hasDropdown
                  ? DropdownButtonHideUnderline(
                      child: Container(
                        decoration: BoxDecoration(
                          color: AppColors.primary,
                          borderRadius: const BorderRadius.only(
                            topRight: Radius.circular(10),
                            bottomRight: Radius.circular(10),
                          ),
                        ),
                        padding: const EdgeInsets.symmetric(horizontal: 15.0),
                        child: DropdownButton<String>(
                          value: selectedDropdownValue,
                          icon: const Icon(
                            Icons.arrow_drop_down,
                            color: Colors.white,
                          ),
                          dropdownColor: AppColors.primary,
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                          items: dropdownItems
                              ?.map((item) => DropdownMenuItem<String>(
                                    value: item,
                                    child: Text(
                                      item,
                                      style: TextStyle(
                                        color: item == selectedDropdownValue
                                            ? Colors.white
                                            : Colors.green.shade200,
                                      ),
                                    ),
                                  ))
                              .toList(),
                          onChanged: onDropdownChanged,
                        ),
                      ),
                    )
                  : (hasSuffixIcon ? suffixIcon : null),
              hintText: hintText,
              hintStyle: hintTextStyle??TextStyle(color: AppColors.lightGray,fontSize: 17),
              fillColor: fillColor ?? Colors.white,
              filled: filled ?? true,
            ),
          ),
        ),
      ],
    );
  }
}