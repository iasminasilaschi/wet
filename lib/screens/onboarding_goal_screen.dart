import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../state/hydration_controller.dart';
import '../widgets/primary_button.dart';
import 'home_screen.dart';

class OnboardingGoalScreen extends StatefulWidget {
  const OnboardingGoalScreen({super.key});

  @override
  State<OnboardingGoalScreen> createState() => _OnboardingGoalScreenState();
}

class _OnboardingGoalScreenState extends State<OnboardingGoalScreen> {
  int _selectedGoal = 2000;

  final List<int> _goalOptions = [1500, 2000, 2500, 3000, 3500, 4000];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 48),
              const Text(
                'Welcome to WET! 💧',
                style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              const Text(
                'Set your daily hydration goal',
                style: TextStyle(fontSize: 18, color: Colors.black54),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 64),
              Expanded(
                child: ListView.builder(
                  itemCount: _goalOptions.length,
                  itemBuilder: (context, index) {
                    final goal = _goalOptions[index];
                    final isSelected = goal == _selectedGoal;

                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12.0),
                      child: Material(
                        color: isSelected
                            ? const Color(0xFFB3E5FC)
                            : Colors.grey[100],
                        borderRadius: BorderRadius.circular(16),
                        child: InkWell(
                          onTap: () {
                            setState(() {
                              _selectedGoal = goal;
                            });
                          },
                          borderRadius: BorderRadius.circular(16),
                          child: Container(
                            padding: const EdgeInsets.all(20),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  '$goal ml',
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: isSelected
                                        ? FontWeight.bold
                                        : FontWeight.normal,
                                  ),
                                ),
                                if (isSelected)
                                  const Icon(
                                    Icons.check_circle,
                                    color: Colors.blue,
                                  ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 24),
              PrimaryButton(
                text: 'Continue',
                onPressed: () async {
                  final navigator = Navigator.of(context);
                  final controller = context.read<HydrationController>();
                  await controller.completeOnboarding(_selectedGoal);

                  if (!mounted) return;

                  navigator.pushReplacement(
                    MaterialPageRoute(builder: (_) => const HomeScreen()),
                  );
                },
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
