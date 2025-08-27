import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../core/constant/colors.dart';

class CustomTextField extends StatefulWidget {
  final String hintText;
  final bool isPassword;
  final FormFieldValidator<String>? validator;
  final Color? fillColor;
  final Color? borderColor;
  final TextInputType keyboardType;
  final bool enabled;
  final TextEditingController? controller;

  const CustomTextField({
    Key? key,
    required this.hintText,
    this.isPassword = false,
    this.validator,
    this.fillColor,
    this.borderColor,
    this.keyboardType = TextInputType.text,
    this.enabled = true,
    this.controller,
  }) : super(key: key);

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  bool _obscure = true;

  @override
  Widget build(BuildContext context) {
    final Color borderClr = widget.borderColor ?? Colors.grey.shade400;

    OutlineInputBorder buildBorder(Color color) {
      return OutlineInputBorder(
        borderRadius: BorderRadius.circular(30.r),
        borderSide: BorderSide(color: color, width: 2),
      );
    }

    return Padding(
      padding: EdgeInsets.symmetric(vertical: 10.h , horizontal: 40.w),
      child: SizedBox(
        width: 350.h,
        child: TextFormField(
           controller: widget.controller,
          obscureText: widget.isPassword ? _obscure : false,
          keyboardType: widget.keyboardType,
          validator: widget.validator,
          enabled: widget.enabled,
          decoration: InputDecoration(
            hintText: widget.hintText,
            filled: true,
            fillColor: widget.fillColor ?? Colors.grey.shade100,
            contentPadding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
            border: buildBorder(borderClr),
            focusedBorder: buildBorder(AppColor.prim),
            enabledBorder: buildBorder(borderClr),
            suffixIcon: widget.isPassword
                ? IconButton(
              icon: Icon(
                _obscure ? Icons.visibility_off : Icons.visibility,
                color: Colors.grey,
              ),
              onPressed: () {
                setState(() {
                  _obscure = !_obscure;
                });
              },
            )
                : null,
          ),
          style: TextStyle(fontSize: 16.sp),
        ),
      ),
    );
  }
}
