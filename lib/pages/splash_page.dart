import 'package:material_ui/material_ui.dart';
import 'package:sajilo_khojai/pages/onboarding_pages/onboarding_page1.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {

  @override
  void initState() {
    super.initState();

    Future.delayed(
      const Duration(seconds: 3),
      () {
        if (!mounted) return;

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => const OnboardingPage1(),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F3F2),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [

                    // App Logo
                    Container(
                      width: 110,
                      height: 110,
                      decoration: BoxDecoration(
                        color: const Color(0xFFE85D3B),
                        borderRadius: BorderRadius.circular(28),
                      ),
                      child: const Icon(
                        Icons.location_on,
                        size: 65,
                        color: Colors.white,
                      ),
                    ),

                    const SizedBox(height: 25),

                    // App Name
                    const Text(
                      "Sajilo Khojai",
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),

                    const SizedBox(height: 12),

                    // Tagline
                    const Text(
                      "Discover restaurants that match you.",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 15,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Loading Indicator
            const CircularProgressIndicator(
              color: Color(0xFFE85D3B),
            ),

            const SizedBox(height: 15),

            const Text(
              "Finding your next favourite place...",
              style: TextStyle(
                color: Colors.grey,
                fontSize: 13,
              ),
            ),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}