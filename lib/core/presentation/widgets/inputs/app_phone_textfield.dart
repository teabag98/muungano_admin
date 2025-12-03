// ignore_for_file: avoid_positional_boolean_parameters


import 'package:flutter/material.dart';
import 'package:flutter_libphonenumber/flutter_libphonenumber.dart';
import 'package:flutter_sim_country_code/flutter_sim_country_code.dart';
import 'package:country_pickers/country.dart';
 import 'package:country_pickers/country_pickers.dart';
import 'package:sacco_admin/core/size_config.dart';
import 'package:sizer/sizer.dart';

//import '../../../utilities/logging_utils.dart';
import 'app_textfields.dart';

class AppNumberTextField extends StatefulWidget {
  final TextEditingController numberController;
  final ValueChanged<String> onCountrySelected;

  final ValueChanged<String>? onChanged;
  final bool isContactEntry;
  final bool isEnabled;

  final String? hintText;

  final ValueChanged<String>? onContactSelected;
  final Function(bool hasFocus)? onFocusChanged;
  final TextStyle? textStyle;
  final TextStyle? hintTextStyle;
  final TextStyle? titleStyle;

  final bool hasTitle;
  final String? title;
  final Widget? titleIcon;

  final Decoration? decoration;

  final FormFieldValidator<String>? validator;

  final InputBorder? border;
  final InputBorder? focusedBorder;
  final InputBorder? enabledborder;

  final bool canChangeCountry;
  final Country? selectedCountry;

  final EdgeInsetsGeometry padding;

  const AppNumberTextField({
    Key? key,
    required this.numberController,
    required this.onCountrySelected,
    this.onChanged,
    this.isContactEntry = false,
    this.isEnabled = true,
    this.canChangeCountry = true,
    this.selectedCountry,
    this.onContactSelected,
    this.onFocusChanged,
    this.textStyle,
    this.hintTextStyle,
    this.validator,
    this.border,
    this.hintText,
    this.focusedBorder,
    this.enabledborder,
    this.padding = EdgeInsets.zero,
    this.decoration = const BoxDecoration(
      borderRadius: BorderRadius.all(Radius.circular(5)),
    ),
    this.titleStyle,
    required this.hasTitle,
    this.title,
    this.titleIcon,
  }) : super(key: key);

  @override
  _AppNumberTextFieldState createState() => _AppNumberTextFieldState();
}

class _AppNumberTextFieldState extends State<AppNumberTextField> {
  late Country _selectedCountry;

  final _focusNode = FocusNode();

  TextEditingController? numberController;

  String flagPath = '';

  @override
  void initState() {
    _selectedCountry = CountryPickerUtils.getCountryByIsoCode('KE');

    if (widget.selectedCountry != null) {
      _selectedCountry = widget.selectedCountry!;
    } else {
      FlutterSimCountryCode.simCountryCode.then(
        (String? code) {
          _selectedCountry = CountryPickerUtils.getCountryByIsoCode(code!);

       

          flagPath = CountryPickerUtils.getFlagImageAssetPath(code);

          widget.onCountrySelected(_selectedCountry.phoneCode);
        },
      ).catchError((e) {
      
        _selectedCountry = CountryPickerUtils.getCountryByIsoCode('KE');
        widget.onCountrySelected(_selectedCountry.phoneCode);
      });
    }

    _focusNode.addListener(() {
      widget.onFocusChanged?.call(_focusNode.hasFocus);
    });

    super.initState();
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  Widget _buildCountryDialogItem(Country country, SizeConfig sc) => Padding(
        padding: EdgeInsets.all(sc.heightScaledSize(8)),
        child: Row(
          children: <Widget>[
            Flexible(
              child: Text(country.phoneCode, style: sc.body1Theme),
            ),
            // CountryPickerUtils.getDefaultFlagImage(country),
            SizedBox(width: sc.heightScaledSize(16)),
            Flexible(
              child: Text(country.name, style: sc.body1Theme),
            )
          ],
        ),
      );

  void _openCountryPickerDialog(SizeConfig sc) => showDialog(
        context: context,
        builder: (context) => CountryPickerDialog(
          titlePadding: EdgeInsets.all(sc.heightScaledSize(8)),
          searchInputDecoration: const InputDecoration(hintText: 'Search...'),
          // isSearchable: true,

          title: Text(
            'Select your country',
            style: sc.h4Theme,
          ),
          onValuePicked: (Country country) {
            widget.onCountrySelected(country.phoneCode);
            flagPath =
                CountryPickerUtils.getFlagImageAssetPath(country.isoCode);
            setState(() => _selectedCountry = country);
          },

          itemBuilder: (item) => _buildCountryDialogItem(item, sc),
        ),
      );

  @override
  Widget build(BuildContext context) {
    final _sc = SizeConfig(context: context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          children: <Widget>[
            widget.hasTitle
                ? Row(
                    children: [
                      Text(widget.title ?? '', style: widget.titleStyle),
                      Text(" *",
                          style: TextStyle(
                              color: Colors.red,
                              fontWeight: FontWeight.bold)),
                    ],
                  )
                : Container(),
          ],
        ),
        widget.hasTitle
            ? SizedBox(
                height: 1.0.h,
              )
            : Container(),
        Container(
          decoration: widget.decoration,

          // height: _sc.heightScaledSize(60),
          padding: EdgeInsets.symmetric(
            horizontal: _sc.heightScaledSize(16),
            // vertical: _sc.heightScaledSize(8),
          ),
          child: Row(
            children: [
              GestureDetector(
                onTap: widget.canChangeCountry
                    ? () => _openCountryPickerDialog(_sc)
                    : null,
                child: SizedBox(
                  child: Row(
                    children: [
                      // Container(
                      //   width: _sc.heightScaledSize(30),
                      //   height: _sc.heightScaledSize(20),
                      //   child: CountryPickerUtils.getDefaultFlagImage(
                      //     _selectedCountry,
                      //   ),
                      // ),
                      SizedBox(width: _sc.heightScaledSize(8)),
                      Text(
                        '(+${_selectedCountry.phoneCode})',
                        style: _sc.body2Theme,
                      ),
                      SizedBox(width: _sc.heightScaledSize(8)),
                      if (widget.canChangeCountry)
                        const Icon(Icons.keyboard_arrow_down),
                      if (widget.canChangeCountry)
                        SizedBox(width: _sc.heightScaledSize(8)),
                    ],
                  ),
                ),
              ),
              Container(
                height: 40,
                width: 1,
                color: Colors.black.withOpacity(0.2),
              ),
              Expanded(
                child: Padding(
                  padding: EdgeInsets.only(left: _sc.heightScaledSize(16)),
                  child: AppTextFields(
                    keyboard: TextInputType.number,
                    controller: widget.numberController,
                    onChanged: widget.onChanged,
                    validator: widget.validator ??
                        (value) {
                          final mbana =
                              "+${_selectedCountry.phoneCode}${value!.split("-").join("")}";
                          final digitsWithNoCode = value!.split("-").join("");
                          // Future.microtask(()async{
                          // final isValidPhone =
                          //     mbana.validatePhoneNumber(digitsWithNoCode);

                          // //
                          // logger.i("MBANA");
                          // logger.i(mbana);
                          // logger.i(isValidPhone);

                          // if (isValidPhone) {
                          //   return null;
                          // }
                          //  });

                          return "Enter a valid phone number";
                        },
                    enabled: widget.isEnabled,
                    focusNode: _focusNode,
                    textFieldStyle: widget.textStyle,
                    hintTextStyle: widget.hintTextStyle,
                    focusedBorder: widget.focusedBorder,
                    border: widget.enabledborder,
                    enabledborder: widget.enabledborder,
                    hintText: widget.hintText,
                    isHint: false,
                    padding: widget.padding,
                    inputFormatters: [
                      LibPhonenumberTextFormatter(
                        country: CountryManager().countries.firstWhere(
                              (e) => e.phoneCode == _selectedCountry.phoneCode,
                              orElse: () => const CountryWithPhoneCode.us(),
                            ),
                      ),
                    ],
                  ),
                ),
              )
            ],
          ),
        ),
      ],
    );
  }
}