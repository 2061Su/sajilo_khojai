import 'package:material_ui/material_ui.dart';
import 'package:sajilo_khojai/theme/app_color.dart';

class MyTextFormFieldWidget extends StatelessWidget {
  const MyTextFormFieldWidget({
    super.key,
    required this.controller,
    required this.labelText,
    required this.errorText,
    this.hintText,
    this.suffixIcon,
    this.isObscure = false,
    this.validator,
  });

  final TextEditingController controller;
  final String labelText;
  final String errorText;
  final String? hintText;
  final IconData? suffixIcon;
  final bool isObscure;
  final String? Function(String?)? validator;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          labelText,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 14,
            color: AppColor.text,
          ),
        ),

        const SizedBox(height: 8),

        TextFormField(
          controller: controller,
          obscureText: isObscure,
          decoration: InputDecoration(
            hintText: hintText,
            filled: true,
            fillColor: AppColor.white,
            suffixIcon: suffixIcon != null
                ? Icon(suffixIcon, color: AppColor.grey)
                : null,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(
                color: AppColor.border,
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(
                color: AppColor.border,
              ),
            ),
          ),
          validator: validator ??
              (value) {
                if (value == null || value.trim().isEmpty) {
                  return errorText;
                }
                return null;
              },
        ),
      ],
    );
  }
}