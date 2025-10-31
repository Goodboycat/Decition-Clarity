import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/decision.dart';
import '../services/decision_provider.dart';

class NewDecisionScreen extends StatefulWidget {
  const NewDecisionScreen({super.key});

  @override
  State<NewDecisionScreen> createState() => _NewDecisionScreenState();
}

class _NewDecisionScreenState extends State<NewDecisionScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  
  double _peace = 50;
  double _joy = 50;
  double _clarity = 50;
  double _complexity = 50;
  double _intuition = 50;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('New Decision'),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _titleController,
              decoration: const InputDecoration(
                labelText: 'Decision Title',
                hintText: 'What decision are you considering?',
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter a title';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _descriptionController,
              decoration: const InputDecoration(
                labelText: 'Description',
                hintText: 'Describe the decision in detail...',
                border: OutlineInputBorder(),
              ),
              maxLines: 3,
            ),
            const SizedBox(height: 24),
            _buildSlider(
              'Peace',
              _peace,
              (value) => setState(() => _peace = value),
              Colors.blue,
              'Does this decision bring peace to your mind?',
            ),
            _buildSlider(
              'Joy',
              _joy,
              (value) => setState(() => _joy = value),
              Colors.amber,
              'Does this decision spark joy in your heart?',
            ),
            _buildSlider(
              'Clarity',
              _clarity,
              (value) => setState(() => _clarity = value),
              Colors.green,
              'How clear are you about this decision?',
            ),
            _buildSlider(
              'Complexity',
              _complexity,
              (value) => setState(() => _complexity = value),
              Colors.purple,
              'Lower is better - simplicity over complexity',
            ),
            _buildSlider(
              'Intuition Alignment',
              _intuition,
              (value) => setState(() => _intuition = value),
              Colors.purple,
              'How aligned is this with your intuition?',
            ),
            const SizedBox(height: 32),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: const Text('Cancel'),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton(
                    onPressed: _saveDecision,
                    child: const Text('Create Decision'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSlider(
    String label,
    double value,
    ValueChanged<double> onChanged,
    Color color,
    String helperText,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              label,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: color.withOpacity(0.2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                value.round().toString(),
                style: TextStyle(
                  color: color,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
        Slider(
          value: value,
          min: 0,
          max: 100,
          divisions: 100,
          activeColor: color,
          onChanged: onChanged,
        ),
        Text(
          helperText,
          style: const TextStyle(
            fontSize: 12,
            color: Colors.grey,
          ),
        ),
        const SizedBox(height: 16),
      ],
    );
  }

  void _saveDecision() {
    if (_formKey.currentState!.validate()) {
      final decision = Decision(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        title: _titleController.text,
        description: _descriptionController.text,
        peace: _peace.round(),
        joy: _joy.round(),
        clarity: _clarity.round(),
        complexity: _complexity.round(),
        intuitionScore: _intuition.round(),
        tags: [],
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );

      Provider.of<DecisionProvider>(context, listen: false)
          .addDecision(decision);

      Navigator.of(context).pop();
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }
}
