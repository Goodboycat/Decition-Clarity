import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/decision_provider.dart';

class AnalyticsScreen extends StatelessWidget {
  const AnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Analytics'),
      ),
      body: Consumer<DecisionProvider>(
        builder: (context, provider, child) {
          if (provider.decisions.isEmpty) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('📊', style: TextStyle(fontSize: 64)),
                  SizedBox(height: 16),
                  Text(
                    'No Analytics Yet',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Start making decisions to see your analytics',
                    style: TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                ],
              ),
            );
          }

          final avgPeace = provider.decisions
                  .map((d) => d.peace)
                  .reduce((a, b) => a + b) /
              provider.decisions.length;
          final avgJoy = provider.decisions
                  .map((d) => d.joy)
                  .reduce((a, b) => a + b) /
              provider.decisions.length;
          final avgClarity = provider.decisions
                  .map((d) => d.clarity)
                  .reduce((a, b) => a + b) /
              provider.decisions.length;

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              _buildStatCard(
                'Total Decisions',
                provider.decisions.length.toString(),
                Icons.assessment,
                Colors.blue,
              ),
              _buildStatCard(
                'Average Peace',
                '${avgPeace.round()}%',
                Icons.favorite,
                Colors.blue,
              ),
              _buildStatCard(
                'Average Joy',
                '${avgJoy.round()}%',
                Icons.mood,
                Colors.amber,
              ),
              _buildStatCard(
                'Average Clarity',
                '${avgClarity.round()}%',
                Icons.lightbulb,
                Colors.green,
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildStatCard(String label, String value, IconData icon, Color color) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: color.withOpacity(0.2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: color, size: 32),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.grey,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    value,
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: color,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
