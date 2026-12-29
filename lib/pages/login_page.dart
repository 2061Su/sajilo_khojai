import 'package:material_ui/material_ui.dart';
import 'package:sajilo_khojai/pages/dashboard_page.dart';
import 'package:sajilo_khojai/pages/signup_page.dart';
import 'package:sajilo_khojai/theme/app_color.dart';
import 'package:sajilo_khojai/widgets/my_button_widget.dart';
import 'package:sajilo_khojai/widgets/my_textformfield_widget.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  bool rememberMe = false;

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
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
              style: TextStyle(
                color: AppColor.text,
                fontSize: 24,
              ),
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
                  "WELCOME BACK",
                  style: TextStyle(
                    color: AppColor.primary,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                const SizedBox(height: 12),

                const Text(
                  "Your next find awaits.",
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    color: AppColor.text,
                  ),
                ),

                const SizedBox(height: 30),

                // Email
                MyTextFormFieldWidget(
                  controller: emailController,
                  labelText: "Email address",
                  hintText: "aarav.sharma@example.com",
                  errorText: "Email is required",
                  suffixIcon: Icons.mail_outline,
                ),

                const SizedBox(height: 25),

                // Password
                MyTextFormFieldWidget(
                  controller: passwordController,
                  labelText: "Password",
                  hintText: "Enter your password",
                  errorText: "Password is required",
                  isObscure: true,
                  suffixIcon: Icons.visibility_off_outlined,
                ),

                const SizedBox(height: 30),

                // Remember Me and Forgot Password
                Row(
                  children: [
                    Checkbox(
                      value: rememberMe,
                      activeColor: AppColor.primary,
                      onChanged: (value) {
                        setState(() {
                          rememberMe = value ?? false;
                        });
                      },
                    ),

                    const Text(
                      "Remember me",
                      style: TextStyle(
                        fontSize: 14,
                        color: AppColor.text,
                      ),
                    ),

                    const Spacer(),

                    TextButton(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                              "Password recovery is not available yet",
                            ),
                          ),
                        );
                      },
                      child: const Text(
                        "Forgot password?",
                        style: TextStyle(
                          color: AppColor.primary,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 25),

                // Login Button
                MyButtonWidget(
                  text: "Log in",
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const DashboardPage(),
                        ),
                      );
                    }
                  },
                ),

                const SizedBox(height: 30),

                const Text(
                  "New to Sajilo Khojai?",
                  style: TextStyle(
                    color: AppColor.grey,
                    fontSize: 16,
                  ),
                ),

                const SizedBox(height: 25),

                // Create Account Button
                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      backgroundColor: AppColor.white,
                      side: const BorderSide(
                        color: AppColor.border,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const SignupPage(),
                        ),
                      );
                    },
                    child: const Text(
                      "Create an account",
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