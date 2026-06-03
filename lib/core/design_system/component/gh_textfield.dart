import 'package:flutter/material.dart';
import 'package:gadget_hub/core/design_system/theme/color.dart';
import 'package:gadget_hub/core/design_system/theme/type.dart';

class GhTextField extends StatelessWidget {
  final bool enabled;
  final TextInputType keyboardType;
  final String? placeholder;
  final String? supportingText;
  final bool isError;
  final bool isValid;
  final String title;
  final bool singleLine;
  final IconData icon;
  final Color iconColor;
  final void Function(String?) onChanged;

  const GhTextField({
    this.enabled = true,
    this.keyboardType = TextInputType.text,
    this.placeholder,
    this.supportingText,
    this.isError = false,
    this.isValid=false,
    required this.title ,
    this.singleLine = true,
    required this.icon,
    this.iconColor = AppColor.primary,
    required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          title,
          style: TypeStyle.labelSmall,
        ),
        SizedBox(height: 4),
        TextField(
          enabled: enabled,
          onChanged: onChanged,
          keyboardType: keyboardType,
          maxLines: singleLine ? 1 : null,
          decoration: InputDecoration(
            hintText: placeholder,
            prefixIcon: Icon(icon, color: iconColor),
            suffixIcon: Icon(isValid ? Icons.check :null, color: AppColor.green),
            filled: true,
            fillColor: Colors.white,
            contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 14),
            labelStyle: TextStyle(color: AppColor.primary),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: isError? AppColor.red : AppColor.primary.withValues(alpha: 0.25)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: AppColor.primary, width: 1.5),
            ),
          ),
        ),
          if (supportingText != null)
          SizedBox(height: 4),
          Text(
            supportingText!,
            style: TypeStyle.bodySmall.copyWith(
              color: isError? AppColor.red : AppColor.black45
            ),
    ),
      ],
    );
  }
}
