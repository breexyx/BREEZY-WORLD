import 'package:flutter/material.dart';
import '../screens/about_screen.dart';
import '../screens/clock_screen.dart';
import '../screens/edits_screen.dart';
import '../screens/home_screen.dart';
import '../screens/profile_screen.dart';
import '../screens/upload_screen.dart';
import '../state/breezy_controller.dart';
import '../theme/breezy_colors.dart';
import '../widgets/auth_sheet.dart';
import '../widgets/pixel_particle_field.dart';

class BreezyShell extends StatefulWidget {
  final BreezyController? controller;
  const BreezyShell({super.key, this.controller});

  @override
  State<BreezyShell> createState() => _BreezyShellState();
}

class _BreezyShellState extends State<BreezyShell> {
  late final BreezyController _controller;
  late final bool _ownsController;

  @override
  void initState() {
    super.initState();
    _ownsController = widget.controller == null;
    _controller = widget.controller ?? BreezyController();
  }

  @override
  void dispose() {
    if (_ownsController) {
      _controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (_, __) {
        final index = _controller.activeIndex;
        final profile = _controller.profile;

        final screens = [
          BreezyHomeScreen(
            featuredEdits: _controller.featuredEdits,
            onEnterWorld: () => _controller.navigateTo(1),
            onOpenClocks: () => _controller.navigateTo(3),
          ),
          EditsScreen(
            edits: _controller.filteredEdits,
            selectedCategory: _controller.selectedCategory,
            onCategoryChanged: _controller.setCategory,
          ),
          UploadScreen(controller: _controller),
          const ClockScreen(),
          const AboutScreen(),
          ProfileScreen(controller: _controller),
        ];

        return Scaffold(
          appBar: AppBar(
            backgroundColor: BreezyColors.background.withOpacity(0.86),
            elevation: 0,
            title: Text(
              'BREEZY WORLD',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontSize: 16,
                    letterSpacing: 0.4,
                  ),
            ),
            actions: [
              Padding(
                padding: const EdgeInsets.only(right: 12),
                child: profile.signedIn
                    ? TextButton(
                        onPressed: () => _controller.navigateTo(5),
                        child: Text(
                          profile.displayName,
                          style: const TextStyle(
                            color: BreezyColors.cyan,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      )
                    : FilledButton(
                        onPressed: () => showAuthSheet(context, _controller),
                        style: FilledButton.styleFrom(
                          backgroundColor: BreezyColors.magenta,
                          foregroundColor: BreezyColors.ink,
                          padding: const EdgeInsets.symmetric(horizontal: 14),
                          minimumSize: const Size(0, 36),
                        ),
                        child: const Text(
                          'Sign In',
                          style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
                        ),
                      ),
              ),
            ],
          ),
          body: Stack(
            children: [
              Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Color(0xFF231740),
                      BreezyColors.background,
                      Color(0xFF1A1E3A),
                    ],
                  ),
                ),
              ),
              const Positioned.fill(child: PixelParticleField()),
              SafeArea(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 240),
                  child: KeyedSubtree(
                    key: ValueKey(index),
                    child: screens[index],
                  ),
                ),
              ),
            ],
          ),
          bottomNavigationBar: NavigationBar(
            selectedIndex: index,
            onDestinationSelected: _controller.navigateTo,
            destinations: const [
              NavigationDestination(
                icon: Icon(Icons.home_outlined),
                selectedIcon: Icon(Icons.home),
                label: 'Home',
              ),
              NavigationDestination(
                icon: Icon(Icons.play_circle_outline),
                selectedIcon: Icon(Icons.play_circle),
                label: 'Edits',
              ),
              NavigationDestination(
                icon: Icon(Icons.cloud_upload_outlined),
                selectedIcon: Icon(Icons.cloud_upload),
                label: 'Upload',
              ),
              NavigationDestination(
                icon: Icon(Icons.schedule_outlined),
                selectedIcon: Icon(Icons.schedule),
                label: 'Clock',
              ),
              NavigationDestination(
                icon: Icon(Icons.info_outline),
                selectedIcon: Icon(Icons.info),
                label: 'About',
              ),
              NavigationDestination(
                icon: Icon(Icons.person_outline),
                selectedIcon: Icon(Icons.person),
                label: 'Profile',
              ),
            ],
          ),
        );
      },
    );
  }
}
