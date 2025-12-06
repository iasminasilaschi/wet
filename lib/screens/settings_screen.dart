import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../state/hydration_controller.dart';
import '../widgets/primary_button.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  late int _dailyGoal;
  late int _cupSize;

  @override
  void initState() {
    super.initState();
    final controller = context.read<HydrationController>();
    _dailyGoal = controller.dailyGoalMl;
    _cupSize = controller.cupSizeMl;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Daily Goal',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              _buildSlider(
                value: _dailyGoal.toDouble(),
                min: 1000,
                max: 5000,
                divisions: 16,
                label: '$_dailyGoal ml',
                onChanged: (value) {
                  setState(() {
                    _dailyGoal = value.toInt();
                  });
                },
              ),
              const SizedBox(height: 32),
              const Text(
                'Cup Size',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              _buildSlider(
                value: _cupSize.toDouble(),
                min: 100,
                max: 500,
                divisions: 16,
                label: '$_cupSize ml',
                onChanged: (value) {
                  setState(() {
                    _cupSize = value.toInt();
                  });
                },
              ),
              const Spacer(),
              PrimaryButton(
                text: 'Save Changes',
                onPressed: () async {
                  final messenger = ScaffoldMessenger.of(context);
                  final navigator = Navigator.of(context);
                  final controller = context.read<HydrationController>();
                  await controller.setDailyGoal(_dailyGoal);
                  await controller.setCupSize(_cupSize);

                  if (!mounted) return;

                  messenger.showSnackBar(
                    const SnackBar(
                      content: Text('Settings saved!'),
                      duration: Duration(seconds: 2),
                    ),
                  );
                  navigator.pop();
                },
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSlider({
    required double value,
    required double min,
    required double max,
    required int divisions,
    required String label,
    required ValueChanged<double> onChanged,
  }) {
    return Column(
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Color(0xFF0277BD),
          ),
        ),
        Slider(
          value: value,
          min: min,
          max: max,
          divisions: divisions,
          label: label,
          onChanged: onChanged,
          activeColor: const Color(0xFF0277BD),
        ),
      ],
    );
  }
}
