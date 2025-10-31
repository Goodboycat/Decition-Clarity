import 'package:flutter/foundation.dart';
import '../models/decision.dart';
import 'storage_service.dart';

class DecisionProvider with ChangeNotifier {
  final StorageService _storage = StorageService();
  List<Decision> _decisions = [];
  bool _isLoading = false;

  List<Decision> get decisions => _decisions;
  bool get isLoading => _isLoading;

  Future<void> loadDecisions() async {
    _isLoading = true;
    notifyListeners();
    
    _decisions = await _storage.loadDecisions();
    
    _isLoading = false;
    notifyListeners();
  }

  Future<void> addDecision(Decision decision) async {
    _decisions.insert(0, decision);
    await _storage.saveDecisions(_decisions);
    notifyListeners();
  }

  Future<void> updateDecision(String id, Decision updatedDecision) async {
    final index = _decisions.indexWhere((d) => d.id == id);
    if (index != -1) {
      _decisions[index] = updatedDecision;
      await _storage.saveDecisions(_decisions);
      notifyListeners();
    }
  }

  Future<void> deleteDecision(String id) async {
    _decisions.removeWhere((d) => d.id == id);
    await _storage.saveDecisions(_decisions);
    notifyListeners();
  }

  List<Decision> getFilteredDecisions(String query, String status) {
    return _decisions.where((decision) {
      final matchesSearch = decision.title.toLowerCase().contains(query.toLowerCase()) ||
          decision.description.toLowerCase().contains(query.toLowerCase());
      final matchesStatus = status == 'all' || decision.status == status;
      return matchesSearch && matchesStatus;
    }).toList();
  }
}
