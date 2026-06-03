import 'package:flutter/material.dart';
import 'package:gadget_hub/core/design_system/theme/color.dart';

import '../theme/type.dart';

class GhPasswordTextField extends StatelessWidget {
  final bool enabled;
  final String? placeholder;
  final String? supportingText;
  final bool isError;
  final bool isValid;
  final String title;
  final IconData icon;
  final Color iconColor;
  final bool isPasswordVisible;
  final void Function() onToggleVisibilityClick;
  final void Function(String?) onChanged;

  const GhPasswordTextField({super.key,
    this.enabled = true,
    this.placeholder,
    this.supportingText,
    this.isError = false,
    this.isValid=false,
    required this.title,
    required this.icon,
    this.iconColor  = AppColor.primary,
    required this.isPasswordVisible ,
    required this.onToggleVisibilityClick,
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
          obscureText: isPasswordVisible?true:false,
          decoration: InputDecoration(
            hintText: placeholder,
            prefixIcon: Icon(icon, color: iconColor),
            suffixIcon: IconButton(onPressed: onToggleVisibilityClick, icon: Icon(isPasswordVisible?Icons.visibility_off:Icons.visibility)),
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
