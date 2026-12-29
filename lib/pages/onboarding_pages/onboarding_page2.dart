import 'package:material_ui/material_ui.dart';
import 'package:sajilo_khojai/pages/onboarding_pages/onboarding_page3.dart';

class OnboardingPage2 extends StatelessWidget {
  const OnboardingPage2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            Icon(
              Icons.recommend,
              size: 120,
              color: Colors.deepOrange,
            ),

            SizedBox(height: 30),

            Text(
              "Personalized Recommendations",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),

            SizedBox(height: 15),

            Text(
              "Get restaurant suggestions based on your preferences, budget and cuisine choices.",
              textAlign: TextAlign.center,
            ),

            SizedBox(height: 50),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const OnboardingPage3(),
                    ),
                  );
                },
                child: const Text("Next"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}