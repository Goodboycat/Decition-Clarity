import 'package:flutter/material.dart';

class MeditationScreen extends StatelessWidget {
  const MeditationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mindful Meditation'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Center(
            child: Column(
              children: [
                Text(
                  'Take a moment to breathe, reflect, and',
                  style: TextStyle(fontSize: 16, color: Colors.grey),
                ),
                Text(
                  'connect with your inner wisdom',
                  style: TextStyle(fontSize: 16, color: Colors.grey),
                ),
              ],
            ),
          ),
          const SizedBox(height: 32),
          _buildMeditationCard(
            context,
            'Breathing Exercise',
            '5 minutes',
            'Calm your mind with guided breathing',
            Colors.blue,
            Icons.air,
          ),
          _buildMeditationCard(
            context,
            'Reflective Meditation',
            '10 minutes',
            'Reflect deeply on your decision',
            Colors.purple,
            Icons.self_improvement,
          ),
          _buildMeditationCard(
            context,
            'Visualization',
            '8 minutes',
            'Visualize the outcomes of your choices',
            Colors.green,
            Icons.visibility,
          ),
        ],
      ),
    );
  }

  Widget _buildMeditationCard(
    BuildContext context,
    String title,
    String duration,
    String description,
    Color color,
    IconData icon,
  ) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: InkWell(
        onTap: () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Starting $title...'),
              duration: const Duration(seconds: 2),
            ),
          );
        },
        borderRadius: BorderRadius.circular(12),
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
                      title,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      description,
                      style: const TextStyle(
                        fontSize: 14,
                        color: Colors.grey,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      duration,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: color,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(Icons.play_circle_fill, color: color, size: 40),
            ],
          ),
        ),
      ),
    );
  }
}
