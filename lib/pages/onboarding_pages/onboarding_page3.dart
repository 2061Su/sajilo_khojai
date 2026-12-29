import 'package:material_ui/material_ui.dart';
import 'package:sajilo_khojai/pages/login_page.dart';

class OnboardingPage3 extends StatelessWidget {
  const OnboardingPage3({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            Icon(
              Icons.favorite,
              size: 120,
              color: Colors.deepOrange,
            ),

            SizedBox(height: 30),

            Text(
              "Save Your Favorites",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),

            SizedBox(height: 15),

            Text(
              "Keep track of restaurants you love and access them anytime.",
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
                      builder: (_) => const LoginPage(),
                    ),
                  );
                },
                child: const Text("Get Started"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}