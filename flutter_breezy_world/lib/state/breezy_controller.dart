import 'package:flutter/foundation.dart';
import '../data/sample_data.dart';
import '../models/edit_item.dart';
import '../models/user_profile.dart';

/// Stage 2 local state controller.
/// Keeps authentication, submissions, and moderation strictly local in memory
/// until Firebase Auth, Firestore, and Storage are approved in Stage 3.
class BreezyController extends ChangeNotifier {
  int _activeIndex = 0;
  String _selectedCategory = 'All';
  UserProfile _profile = const UserProfile();
  final List<EditItem> _edits = List<EditItem>.from(initialEdits);

  int get activeIndex => _activeIndex;
  String get selectedCategory => _selectedCategory;
  UserProfile get profile => _profile;
  List<EditItem> get allEdits => List.unmodifiable(_edits);

  List<EditItem> get approvedEdits =>
      _edits.where((e) => e.status == SubmissionStatus.approved).toList();

  List<EditItem> get featuredEdits =>
      approvedEdits.where((e) => e.isFeatured).take(3).toList();

  List<EditItem> get filteredEdits {
    if (_selectedCategory == 'All') return approvedEdits;
    return approvedEdits
        .where((e) => e.category == _selectedCategory)
        .toList();
  }

  List<EditItem> get userSubmissions =>
      _edits.where((e) => e.creatorHandle == _profile.username).toList();

  void navigateTo(int index) {
    if (_activeIndex == index) return;
    _activeIndex = index.clamp(0, 5);
    notifyListeners();
  }

  void setCategory(String category) {
    if (_selectedCategory == category) return;
    _selectedCategory = category;
    notifyListeners();
  }

  void signInLocal({
    required String email,
    String? displayName,
  }) {
    final prefix = email.split('@').first.trim();
    final cleanHandle =
        prefix.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]'), '');
    final fallbackName = prefix.isEmpty
        ? 'Breezy Creator'
        : prefix[0].toUpperCase() + prefix.substring(1);

    _profile = _profile.copyWith(
      signedIn: true,
      email: email.trim(),
      displayName: (displayName != null && displayName.trim().isNotEmpty)
          ? displayName.trim()
          : fallbackName,
      username: '@${cleanHandle.isEmpty ? 'creator' : cleanHandle}',
    );
    notifyListeners();
  }

  void signInGooglePreview() {
    _profile = _profile.copyWith(
      signedIn: true,
      email: 'creator@breezyworld.preview',
      displayName: 'Breezy Creator',
      username: '@breezycreator',
    );
    notifyListeners();
  }

  void updateProfile({
    String? displayName,
    String? username,
    String? bio,
  }) {
    _profile = _profile.copyWith(
      displayName: displayName,
      username: username,
      bio: bio,
    );
    notifyListeners();
  }

  void toggleAdminPreview() {
    if (!_profile.signedIn) return;
    _profile = _profile.copyWith(isAdminPreview: !_profile.isAdminPreview);
    notifyListeners();
  }

  void signOut() {
    _profile = const UserProfile();
    notifyListeners();
  }

  void submitEdit({
    required String title,
    required String description,
    required String category,
    String? localVideoPath,
  }) {
    final now = DateTime.now();
    final dateStr =
        '${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';

    _edits.insert(
      0,
      EditItem(
        id: 'local-${now.millisecondsSinceEpoch}',
        title: title.trim(),
        description: description.trim().isEmpty
            ? 'Local Stage 2 submission queued for admin approval.'
            : description.trim(),
        creator: _profile.displayName,
        creatorHandle: _profile.username,
        category: category,
        duration: '01:00',
        year: now.year.toString(),
        createdAt: dateStr,
        localVideoPath: localVideoPath,
        status: SubmissionStatus.pending,
      ),
    );
    notifyListeners();
  }

  void moderateEdit(String id, SubmissionStatus status) {
    final idx = _edits.indexWhere((e) => e.id == id);
    if (idx == -1) return;
    _edits[idx] = _edits[idx].copyWith(status: status);
    notifyListeners();
  }

  void deleteEdit(String id) {
    _edits.removeWhere((e) => e.id == id);
    notifyListeners();
  }
}
