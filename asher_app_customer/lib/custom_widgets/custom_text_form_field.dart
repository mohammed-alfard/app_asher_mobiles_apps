import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CustomTextFormField extends StatefulWidget {
  CustomTextFormField({
    super.key,
    this.controller,
    required this.textInputType,
    required this.hint,
    required this.validator,
    this.readOnly = false,
    this.prefix,
    this.suffix,
    this.isObscure,
    required this.isEnabled,
    this.lable,
    this.textAlign,
this.inputFormatters,
    this.onChanged,
  });
  final TextEditingController? controller;
  final TextInputType textInputType;
  final String hint;
  Function(String)? onChanged;
  final String? Function(String?)? validator;
  final bool isEnabled;
  final bool? readOnly;
  final IconData? prefix, suffix;
  final bool? isObscure;
  List<TextInputFormatter>? inputFormatters;
  String? lable;
  TextAlign? textAlign;// Accept custom text alignment from parent

  @override
  State<CustomTextFormField> createState() => _CustomTextFormFieldState();
}

class _CustomTextFormFieldState extends State<CustomTextFormField> {
  late bool obscure;

  @override
  void initState() {
    obscure = widget.isObscure ?? false;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: widget.controller,
      keyboardType: widget.textInputType,
      inputFormatters: widget.inputFormatters,
      decoration: InputDecoration(
        labelText: widget.lable,
        hintText: widget.hint,
        // prefix: const Padding(
        //   padding: EdgeInsets.only(right: 8),
        //   child: Text("+1", style: TextStyle(color: Colors.black87)),
        // ),
        prefixIcon:widget.prefix != null ? Icon(widget.prefix, color: Color(0xFFE2652B)):null,
       suffix: widget.suffix != null 
    ? Icon(widget.suffix, color: const Color(0xFFE2652B)) 
    : null,

        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: Color(0xFFE2652B), width: 2),
        ),
        filled: true,
        fillColor: Colors.grey.shade50,
      ),
    );
  }
}
