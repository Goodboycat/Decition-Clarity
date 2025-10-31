import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/decision_provider.dart';
import '../widgets/decision_card.dart';
import 'new_decision_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  String _searchQuery = '';
  String _statusFilter = 'all';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Your Decisions'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add_circle),
            onPressed: () => _navigateToNewDecision(),
            tooltip: 'New Decision',
          ),
        ],
      ),
      body: Column(
        children: [
          _buildSearchAndFilter(),
          Expanded(child: _buildDecisionsList()),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _navigateToNewDecision(),
        icon: const Icon(Icons.add),
        label: const Text('New Decision'),
        backgroundColor: const Color(0xFF0073E6),
      ),
    );
  }

  Widget _buildSearchAndFilter() {
    return Container(
      padding: const EdgeInsets.all(16),
      color: Colors.white,
      child: Column(
        children: [
          TextField(
            decoration: InputDecoration(
              hintText: 'Search decisions...',
              prefixIcon: const Icon(Icons.search),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              filled: true,
              fillColor: const Color(0xFFF8FAFC),
            ),
            onChanged: (value) => setState(() => _searchQuery = value),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              _buildFilterChip('All', 'all'),
              const SizedBox(width: 8),
              _buildFilterChip('Evaluating', 'evaluating'),
              const SizedBox(width: 8),
              _buildFilterChip('Completed', 'completed'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String label, String value) {
    final isSelected = _statusFilter == value;
    return FilterChip(
      label: Text(label),
      selected: isSelected,
      onSelected: (selected) {
        setState(() => _statusFilter = value);
      },
      selectedColor: const Color(0xFF0073E6).withOpacity(0.2),
      checkmarkColor: const Color(0xFF0073E6),
    );
  }

  Widget _buildDecisionsList() {
    return Consumer<DecisionProvider>(
      builder: (context, provider, child) {
        if (provider.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        final filteredDecisions = provider.getFilteredDecisions(
          _searchQuery,
          _statusFilter,
        );

        if (filteredDecisions.isEmpty) {
          return _buildEmptyState();
        }

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: filteredDecisions.length,
          itemBuilder: (context, index) {
            return DecisionCard(
              decision: filteredDecisions[index],
              onDelete: () => _deleteDecision(filteredDecisions[index].id),
            );
          },
        );
      },
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            '🧘',
            style: TextStyle(fontSize: 64),
          ),
          const SizedBox(height: 16),
          Text(
            _searchQuery.isEmpty && _statusFilter == 'all'
                ? 'No decisions yet'
                : 'No decisions found',
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            _searchQuery.isEmpty && _statusFilter == 'all'
                ? 'Start your mindful decision-making journey'
                : 'Try adjusting your filters',
            style: const TextStyle(
              fontSize: 16,
              color: Colors.grey,
            ),
          ),
          if (_searchQuery.isEmpty && _statusFilter == 'all') ...[
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: () => _navigateToNewDecision(),
              icon: const Icon(Icons.add),
              label: const Text('Create Your First Decision'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 12,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  void _navigateToNewDecision() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => const NewDecisionScreen(),
      ),
    );
  }

  void _deleteDecision(String id) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Decision'),
        content: const Text('Are you sure you want to delete this decision?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Provider.of<DecisionProvider>(context, listen: false)
                  .deleteDecision(id);
              Navigator.of(context).pop();
            },
            child: const Text(
              'Delete',
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }
}
