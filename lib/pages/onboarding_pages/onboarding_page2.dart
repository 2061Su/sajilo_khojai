import 'package:material_ui/material_ui.dart';
import 'package:sajilo_khojai/pages/onboarding_pages/onboarding_page3.dart';


class OnboardingPage2 extends StatelessWidget {
  const OnboardingPage2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F3F2),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [

              const SizedBox(height: 30),

              const Text(
                "02 / 03",
                style: TextStyle(
                  color: Color(0xFFE85D3B),
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),

              const Spacer(),

              Container(
                width: 220,
                height: 220,
                decoration: BoxDecoration(
                  color: const Color(0xFFFFE7DE),
                  borderRadius: BorderRadius.circular(35),
                ),
                child: const Icon(
                  Icons.restaurant_menu,
                  size: 110,
                  color: Color(0xFFE85D3B),
                ),
              ),

              const SizedBox(height: 40),

              const Text(
                "Made Just for You",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),

              const SizedBox(height: 15),

              const Text(
                "Get restaurant recommendations based on your budget, favourite cuisines and preferences.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 15,
                  color: Colors.grey,
                ),
              ),

              const Spacer(),

              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFE85D3B),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const OnboardingPage3(),
                      ),
                    );
                  },
                  child: const Text(
                    "Next →",
                    style: TextStyle(
                      fontSize: 16,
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
    );
  }
}