enum SubmissionStatus { pending, approved, rejected }

class EditItem {
  final String id;
  final String title;
  final String description;
  final String creator;
  final String creatorHandle;
  final String category;
  final String duration;
  final String year;
  final String createdAt;
  final String? thumbnailAsset;
  final String? localVideoPath;
  final bool isFeatured;
  final SubmissionStatus status;

  const EditItem({
    required this.id,
    required this.title,
    this.description = '',
    required this.creator,
    this.creatorHandle = '@creator',
    required this.category,
    required this.duration,
    this.year = '2026',
    this.createdAt = '2026-12-23',
    this.thumbnailAsset,
    this.localVideoPath,
    this.isFeatured = false,
    this.status = SubmissionStatus.approved,
  });

  EditItem copyWith({
    String? id,
    String? title,
    String? description,
    String? creator,
    String? creatorHandle,
    String? category,
    String? duration,
    String? year,
    String? createdAt,
    String? thumbnailAsset,
    String? localVideoPath,
    bool? isFeatured,
    SubmissionStatus? status,
  }) {
    return EditItem(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      creator: creator ?? this.creator,
      creatorHandle: creatorHandle ?? this.creatorHandle,
      category: category ?? this.category,
      duration: duration ?? this.duration,
      year: year ?? this.year,
      createdAt: createdAt ?? this.createdAt,
      thumbnailAsset: thumbnailAsset ?? this.thumbnailAsset,
      localVideoPath: localVideoPath ?? this.localVideoPath,
      isFeatured: isFeatured ?? this.isFeatured,
      status: status ?? this.status,
    );
  }
}
