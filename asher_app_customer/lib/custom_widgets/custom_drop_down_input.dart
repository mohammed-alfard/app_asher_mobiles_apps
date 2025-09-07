import 'package:flutter/material.dart';
import 'package:asher_app_customer/core/themes/app_input_decoration.dart';

class CustomDropDownInput<T> extends StatelessWidget {
  const CustomDropDownInput({
    super.key,
    this.hint,
    this.value,
    required this.items,
    required this.onChanged,
    this.filledColor,
    this.iconColor,
    this.selectedTextColor,
    this.validator,
    this.height = 50,
    this.label,
  });

  final String? hint;
  final String? label;
  final T? value;
  final List<DropdownMenuItem<T>> items;
  final Function(T? value) onChanged;
  final Color? filledColor, iconColor, selectedTextColor;
  final FormFieldValidator<T>? validator;
  final double height;

  @override
  Widget build(BuildContext context) {
    // Center all dropdown items
    final centeredItems = items.map((item) {
      return DropdownMenuItem<T>(
        value: item.value,
        child: (item.child is Text)
            ? Text((item.child as Text).data ?? '', textAlign: TextAlign.center)
            : item.child,
      );
    }).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label?.isNotEmpty ?? false)
          Padding(
            padding: const EdgeInsets.only(bottom: 12.0),
            child: Text(label!, style: const TextStyle(fontSize: 16)),
          ),
        Container(
          height: height,
          constraints: BoxConstraints(minHeight: height),
          child: DropdownButtonFormField<T>(
            alignment: Alignment.center,
            hint: Text(
              hint ?? '',
              style: AppInputDecoration.hintStyle,
              textAlign: TextAlign.center,
            ),
            icon: Icon(
              Icons.keyboard_arrow_down_rounded,
              color: iconColor ?? Colors.grey[600],
              size: 18.0,
            ),
            dropdownColor: Colors.white,
            isExpanded: true,
            isDense: true,
            validator: validator,
            initialValue: value,
            onChanged: onChanged,
            decoration: InputDecoration(
              border: AppInputDecoration.border(),
              focusedBorder: AppInputDecoration.border(),
              enabledBorder: AppInputDecoration.border(),
              errorBorder: AppInputDecoration.errorBorder(),
              focusedErrorBorder: AppInputDecoration.errorBorder(),
              hintStyle: AppInputDecoration.hintStyle,
              fillColor: filledColor ?? AppInputDecoration.defaultFillColor,
              filled: true,
              contentPadding: const EdgeInsets.symmetric(
                vertical: 0,
                horizontal: 12,
              ),
            ),
            items: centeredItems,
            selectedItemBuilder: (context) => items.map((item) {
              final text = (item.child as Text).data ?? '';
              return Center(
                child: Text(
                  text,
                  style: TextStyle(color: selectedTextColor ?? Colors.black),
                  textAlign: TextAlign.center,
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}
