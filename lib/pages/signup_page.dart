import 'package:material_ui/material_ui.dart';
import 'package:sajilo_khojai/theme/app_color.dart';
import 'package:sajilo_khojai/widgets/my_textformfield_widget.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final fullNameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  String selectedGender = "Male";
  String selectedRole = "Customer";
  bool agreeToTerms = false;

  @override
  void dispose() {
    fullNameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.background,

      appBar: AppBar(
        backgroundColor: AppColor.white,
        elevation: 0,
        automaticallyImplyLeading: false,
        toolbarHeight: 80,
        title: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: AppColor.primary,
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Icon(
                Icons.location_on_outlined,
                color: Colors.white,
                size: 28,
              ),
            ),
            const SizedBox(width: 14),
            const Text(
              "Sajilo Khojai",
              style: TextStyle(fontSize: 24, color: AppColor.text),
            ),
          ],
        ),
      ),

      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 15),

                const Text(
                  "A TASTE OF SOMETHING NEW",
                  style: TextStyle(
                    color: AppColor.primary,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                const SizedBox(height: 12),

                const Text(
                  "Find your people. And places.",
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    height: 1.2,
                    color: AppColor.text,
                  ),
                ),

                const SizedBox(height: 30),

                MyTextFormFieldWidget(
                  controller: fullNameController,
                  labelText: "Full name",
                  hintText: "Aarav Sharma",
                  errorText: "Full name is required",
                ),

                const SizedBox(height: 25),

                const Text(
                  "Gender",
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: AppColor.text,
                  ),
                ),

                const SizedBox(height: 10),

                Row(
                  children: [
                    Row(
                      children: [
                        Radio<String>(
                          value: "Male",
                          groupValue: selectedGender,
                          activeColor: AppColor.primary,
                          onChanged: (value) {
                            setState(() {
                              selectedGender = value!;
                            });
                          },
                        ),
                        const Text("Male"),
                      ],
                    ),

                    const SizedBox(width: 20),

                    Row(
                      children: [
                        Radio<String>(
                          value: "Female",
                          groupValue: selectedGender,
                          activeColor: AppColor.primary,
                          onChanged: (value) {
                            setState(() {
                              selectedGender = value!;
                            });
                          },
                        ),
                        const Text("Female"),
                      ],
                    ),
                  ],
                ),

                const SizedBox(height: 25),

                MyTextFormFieldWidget(
                  controller: emailController,
                  labelText: "Email address",
                  hintText: "aarav.sharma@example.com",
                  errorText: "Email is required",
                  suffixIcon: Icons.mail_outline,
                ),

                const SizedBox(height: 25),

                MyTextFormFieldWidget(
                  controller: passwordController,
                  labelText: "Password",
                  hintText: "Enter password",
                  errorText: "Password is required",
                  isObscure: true,
                  suffixIcon: Icons.visibility_off_outlined,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Password is required";
                    }
                    if (value.length < 8) {
                      return "Password must be at least 8 characters";
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 25),

                MyTextFormFieldWidget(
                  controller: confirmPasswordController,
                  labelText: "Confirm password",
                  hintText: "Confirm password",
                  errorText: "Confirm password is required",
                  isObscure: true,
                  suffixIcon: Icons.visibility_off_outlined,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Confirm password is required";
                    }
                    if (value != passwordController.text) {
                      return "Passwords do not match";
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 15),

                const Text(
                  "✓ At least 8 characters · Both passwords match",
                  style: TextStyle(color: AppColor.success, fontSize: 12),
                ),

                const SizedBox(height: 30),

                const Text(
                  "I'm joining as a",
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: AppColor.text,
                  ),
                ),

                const SizedBox(height: 20),

                Row(
                  children: [
                    OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        backgroundColor: selectedRole == "Customer"
                            ? AppColor.lightOrange
                            : AppColor.white,
                        side: BorderSide(
                          color: selectedRole == "Customer"
                              ? AppColor.primary
                              : AppColor.border,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: () {
                        setState(() {
                          selectedRole = "Customer";
                        });
                      },
                      child: Text(
                        "✓ Customer",
                        style: TextStyle(
                          color: selectedRole == "Customer"
                              ? AppColor.primary
                              : AppColor.grey,
                        ),
                      ),
                    ),

                    const SizedBox(width: 10),

                    OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        backgroundColor: selectedRole == "Restaurant Owner"
                            ? AppColor.lightOrange
                            : AppColor.white,
                        side: BorderSide(
                          color: selectedRole == "Restaurant Owner"
                              ? AppColor.primary
                              : AppColor.border,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: () {
                        setState(() {
                          selectedRole = "Restaurant Owner";
                        });
                      },
                      child: Text(
                        "Restaurant Owner",
                        style: TextStyle(
                          color: selectedRole == "Restaurant Owner"
                              ? AppColor.primary
                              : AppColor.grey,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                Row(
                  children: [
                    Checkbox(
                      value: agreeToTerms,
                      activeColor: AppColor.primary,
                      onChanged: (value) {
                        setState(() {
                          agreeToTerms = value ?? false;
                        });
                      },
                    ),

                    const Expanded(
                      child: Text(
                        "I agree to the Terms of Service and Privacy Policy.",
                        style: TextStyle(fontSize: 13),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColor.primary,
                      foregroundColor: AppColor.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        if (!agreeToTerms) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text(
                                "Please agree to the Terms and Privacy Policy",
                              ),
                            ),
                          );
                          return;
                        }

                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              "Account form validated for $selectedRole",
                            ),
                          ),
                        );
                      }
                    },
                    child: const Text(
                      "➜  Create account",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 25),

                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      backgroundColor: AppColor.white,
                      side: const BorderSide(color: AppColor.border),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: const Text(
                      "Log in",
                      style: TextStyle(
                        color: AppColor.text,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
