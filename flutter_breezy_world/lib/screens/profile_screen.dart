import 'package:flutter/material.dart';
import '../state/breezy_controller.dart';
import '../theme/breezy_colors.dart';
import '../widgets/auth_sheet.dart';
import '../widgets/glass_panel.dart';
import 'admin_screen.dart';

class ProfileScreen extends StatefulWidget {
  final BreezyController controller;
  const ProfileScreen({super.key, required this.controller});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _editing = false;
  late TextEditingController _nameCtrl;
  late TextEditingController _userCtrl;
  late TextEditingController _bioCtrl;

  @override
  void initState() {
    super.initState();
    final p = widget.controller.profile;
    _nameCtrl = TextEditingController(text: p.displayName);
    _userCtrl = TextEditingController(text: p.username);
    _bioCtrl = TextEditingController(text: p.bio);
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _userCtrl.dispose();
    _bioCtrl.dispose();
    super.dispose();
  }

  void _toggleEdit() {
    final p = widget.controller.profile;
    if (!_editing) {
      _nameCtrl.text = p.displayName;
      _userCtrl.text = p.username;
      _bioCtrl.text = p.bio;
    }
    setState(() => _editing = !_editing);
  }

  void _save() {
    widget.controller.updateProfile(
      displayName: _nameCtrl.text.trim().isEmpty
          ? widget.controller.profile.displayName
          : _nameCtrl.text.trim(),
      username: _userCtrl.text.trim().isEmpty
          ? widget.controller.profile.username
          : _userCtrl.text.trim(),
      bio: _bioCtrl.text.trim(),
    );
    setState(() => _editing = false);
  }

  @override
  Widget build(BuildContext context) {
    final profile = widget.controller.profile;

    if (!profile.signedIn) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: GlassPanel(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const CircleAvatar(
                  radius: 36,
                  backgroundColor: BreezyColors.surfaceElevated,
                  child: Icon(Icons.person_outline_rounded, size: 34, color: BreezyColors.cyan),
                ),
                const SizedBox(height: 14),
                Text(
                  'Visitor Profile',
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontSize: 22),
                ),
                const SizedBox(height: 8),
                const Text(
                  'You are exploring as a public visitor. Sign in with an optional local account to edit your profile, view upload history, and access the Admin Preview.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: BreezyColors.muted, fontSize: 13, height: 1.5),
                ),
                const SizedBox(height: 18),
                FilledButton(
                  onPressed: () => showAuthSheet(context, widget.controller),
                  style: FilledButton.styleFrom(
                    backgroundColor: BreezyColors.magenta,
                    foregroundColor: BreezyColors.ink,
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                  ),
                  child: const Text('Sign In / Register', style: TextStyle(fontWeight: FontWeight.w700)),
                ),
              ],
            ),
          ),
        ),
      );
    }

    final submissions = widget.controller.userSubmissions;

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
      children: [
        GlassPanel(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const CircleAvatar(
                    radius: 28,
                    backgroundColor: BreezyColors.violet,
                    child: Icon(Icons.person, color: BreezyColors.ink, size: 28),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          profile.displayName,
                          style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontSize: 19),
                        ),
                        Text(
                          '${profile.username} · ${profile.email}',
                          style: const TextStyle(color: BreezyColors.cyan, fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                profile.bio,
                style: const TextStyle(color: BreezyColors.ink, fontSize: 13, height: 1.5),
              ),
              const SizedBox(height: 16),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  OutlinedButton(
                    onPressed: _toggleEdit,
                    style: OutlinedButton.styleFrom(
                      foregroundColor: BreezyColors.ink,
                      side: const BorderSide(color: BreezyColors.hairline),
                    ),
                    child: Text(_editing ? 'Cancel' : 'Edit Profile'),
                  ),
                  OutlinedButton.icon(
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => AdminScreen(controller: widget.controller),
                        ),
                      );
                    },
                    icon: const Icon(Icons.shield_outlined, size: 17, color: BreezyColors.orange),
                    label: const Text('Admin Dashboard'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: BreezyColors.ink,
                      side: const BorderSide(color: BreezyColors.hairline),
                    ),
                  ),
                  TextButton.icon(
                    onPressed: widget.controller.signOut,
                    icon: const Icon(Icons.logout_rounded, size: 17, color: BreezyColors.orange),
                    label: const Text('Logout', style: TextStyle(color: BreezyColors.orange)),
                  ),
                ],
              ),
            ],
          ),
        ),
        if (_editing) ...[
          const SizedBox(height: 14),
          GlassPanel(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextField(
                  controller: _nameCtrl,
                  decoration: _inputDecoration('Display name'),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _userCtrl,
                  decoration: _inputDecoration('Username'),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _bioCtrl,
                  maxLines: 2,
                  decoration: _inputDecoration('Bio'),
                ),
                const SizedBox(height: 14),
                FilledButton(
                  onPressed: _save,
                  style: FilledButton.styleFrom(
                    backgroundColor: BreezyColors.cyan,
                    foregroundColor: BreezyColors.background,
                  ),
                  child: const Text('Save Profile', style: TextStyle(fontWeight: FontWeight.w700)),
                ),
              ],
            ),
          ),
        ],
        const SizedBox(height: 22),
        Text(
          'Upload History',
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontSize: 19),
        ),
        const SizedBox(height: 10),
        GlassPanel(
          child: submissions.isEmpty
              ? const Text(
                  'No local submissions yet. Upload a video to track review status here.',
                  style: TextStyle(color: BreezyColors.muted, fontSize: 13),
                )
              : Column(
                  children: [
                    for (int i = 0; i < submissions.length; i++) ...[
                      if (i > 0) const Divider(color: BreezyColors.hairline, height: 22),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  submissions[i].title,
                                  style: const TextStyle(
                                    color: BreezyColors.ink,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                Text(
                                  '${submissions[i].category} · ${submissions[i].createdAt}',
                                  style: const TextStyle(color: BreezyColors.muted, fontSize: 12),
                                ),
                              ],
                            ),
                          ),
                          Text(
                            submissions[i].status.name.toUpperCase(),
                            style: const TextStyle(
                              color: BreezyColors.magenta,
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
        ),
      ],
    );
  }

  InputDecoration _inputDecoration(String label) {
    return InputDecoration(
      labelText: label,
      filled: true,
      fillColor: BreezyColors.background,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: BreezyColors.hairline),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: BreezyColors.hairline),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: BreezyColors.cyan),
      ),
    );
  }
}
