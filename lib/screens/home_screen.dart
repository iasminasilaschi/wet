import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../state/hydration_controller.dart';
import '../widgets/mascot.dart';
import '../widgets/progress_circle.dart';
import '../widgets/primary_button.dart';
import 'settings_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('WET'),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              Navigator.of(
                context,
              ).push(MaterialPageRoute(builder: (_) => const SettingsScreen()));
            },
          ),
        ],
      ),
      body: SafeArea(
        child: Consumer<HydrationController>(
          builder: (context, controller, child) {
            return Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 32),
                  // Progress display
                  Text(
                    '${controller.todayIntakeMl} ml / ${controller.dailyGoalMl} ml',
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${(controller.progress * 100).toInt()}% of daily goal',
                    style: const TextStyle(fontSize: 16, color: Colors.black54),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 48),
                  // Progress circle with mascot
                  Expanded(
                    child: Center(
                      child: ProgressCircle(
                        progress: controller.progress,
                        size: 280,
                        child: const Mascot(size: 200),
                      ),
                    ),
                  ),
                  const SizedBox(height: 48),
                  // Add drink button
                  PrimaryButton(
                    text: '+ ${controller.cupSizeMl} ml',
                    onPressed: () async {
                      await controller.addDrink();
                    },
                    large: true,
                  ),
                  const SizedBox(height: 16),
                  // Motivational message
                  if (controller.progress >= 1.0)
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.green[50],
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Text(
                        '🎉 Great job! You reached your daily goal!',
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.green,
                          fontWeight: FontWeight.w500,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  const SizedBox(height: 24),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
