class JobModel {
  final String slug;
  final String title;
  final String companyName;
  final String location;
  final String description; // HTML string
  final String url;
  final List<String> tags;
  final List<String> jobTypes;
  final bool remote;
  final int createdAt;

  JobModel({
    required this.slug,
    required this.title,
    required this.companyName,
    required this.location,
    required this.description,
    required this.url,
    required this.tags,
    required this.jobTypes,
    required this.remote,
    required this.createdAt,
  });

  factory JobModel.fromJson(Map<String, dynamic> json) {
    return JobModel(
      slug: json['slug']?.toString() ?? '',
      title: json['title']?.toString() ?? 'Untitled',
      companyName: json['company_name']?.toString() ?? 'Unknown',
      location: json['location']?.toString() ?? 'Remote',
      description: json['description']?.toString() ?? '',
      url: json['url']?.toString() ?? '',
      tags: (json['tags'] as List?)?.map((e) => e.toString()).toList() ?? [],
      jobTypes: (json['job_types'] as List?)?.map((e) => e.toString()).toList() ?? [],
      remote: json['remote'] as bool? ?? false,
      createdAt: json['created_at'] as int? ?? 0,
    );
  }

  String get timeAgo {
    if (createdAt == 0) return 'Unknown';
    final now = DateTime.now();
    final postDate = DateTime.fromMillisecondsSinceEpoch(createdAt * 1000);
    final difference = now.difference(postDate);

    if (difference.isNegative) {
      return 'Just now';
    }

    if (difference.inDays >= 365) {
      final years = (difference.inDays / 365).floor();
      return '$years${years == 1 ? 'y' : 'y'} ago';
    } else if (difference.inDays >= 30) {
      final months = (difference.inDays / 30).floor();
      return '$months${months == 1 ? 'mo' : 'mo'} ago';
    } else if (difference.inDays >= 7) {
      final weeks = (difference.inDays / 7).floor();
      return '$weeks${weeks == 1 ? 'w' : 'w'} ago';
    } else if (difference.inDays >= 1) {
      return '${difference.inDays}d ago';
    } else if (difference.inHours >= 1) {
      return '${difference.inHours}h ago';
    } else if (difference.inMinutes >= 1) {
      return '${difference.inMinutes}m ago';
    } else {
      return 'Just now';
    }
  }
}
