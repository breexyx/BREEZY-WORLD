class UserProfile {
  final bool signedIn;
  final bool isAdminPreview;
  final String displayName;
  final String username;
  final String email;
  final String bio;

  const UserProfile({
    this.signedIn = false,
    this.isAdminPreview = false,
    this.displayName = 'Breezy Creator',
    this.username = '@breezycreator',
    this.email = 'creator@breezyworld.preview',
    this.bio =
        'Visual artist exploring futuristic street motion, graffiti pigments, and digital glitch cinema.',
  });

  UserProfile copyWith({
    bool? signedIn,
    bool? isAdminPreview,
    String? displayName,
    String? username,
    String? email,
    String? bio,
  }) {
    return UserProfile(
      signedIn: signedIn ?? this.signedIn,
      isAdminPreview: isAdminPreview ?? this.isAdminPreview,
      displayName: displayName ?? this.displayName,
      username: username ?? this.username,
      email: email ?? this.email,
      bio: bio ?? this.bio,
    );
  }
}
