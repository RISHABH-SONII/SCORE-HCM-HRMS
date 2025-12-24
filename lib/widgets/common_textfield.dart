import 'package:flutter/material.dart';
import 'package:score_hcm/utils/appColors.dart';

class CommonTextField extends StatelessWidget {
  // final String labelText;
  final TextEditingController controller;
  final bool readOnly;
  final VoidCallback? onTap;
  final Widget? suffixIcon;
  final TextInputType keyboardType;
  final Color fillColor;
  final Color borderColor;
  final double borderRadius;
  final int? maxLines;
  final String? hint;
  final TextStyle? hintStyle;
  final EdgeInsets? contentPadding;
  final BoxConstraints? suffixConstraints;

  const CommonTextField({
    Key? key,
    // required this.labelText,
    required this.controller,
    this.readOnly = false,
    this.onTap,
    this.suffixIcon,
    this.keyboardType = TextInputType.text,
    this.fillColor = Colors.white, // Default fill color
    this.borderColor = Colors.grey, // Default border color
    this.borderRadius = 8.0, // Default border radius
    this.maxLines,
    this.hint,
    this.hintStyle,
    this.contentPadding,
    this.suffixConstraints,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      readOnly: readOnly,
      maxLines: maxLines,
      onTap: onTap,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        suffixIconConstraints: suffixConstraints,
        contentPadding: contentPadding,
        isDense: true,
        // hint: hint != null ? Text(hint!,style: hintStyle,) : const Text(""),
        //labelText: labelText,
        hintText: hint ?? "",
        hintStyle: hintStyle,
        suffixIcon: suffixIcon,
        filled: true,
        fillColor: Colors.white, // Background color
        disabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(
            color: Colors.grey,
            width: 1,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(
            color: Colors.grey,
            width: 1,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(
            color: AppColors.Purple,
            width: 1,
          ),
        ),
        // enabledBorder: OutlineInputBorder(
        //   borderRadius: BorderRadius.circular(0), // Custom border radius
        //   borderSide: BorderSide(color: Colors.white), // Border color when enabled
        // ),
        // focusedBorder: OutlineInputBorder(
        //   borderRadius: BorderRadius.circular(0), // Custom border radius
        //   borderSide: BorderSide(color: Colors.white, width: 2.0), // Border color when focused
        // ),
        // border: OutlineInputBorder(
        //   borderRadius: BorderRadius.circular(0), // Custom border radius
        // ),
      ),
    );
  }
}
