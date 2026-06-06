import 'package:flutter_test/flutter_test.dart';
import 'package:hire_hub/app/data/models/job_model.dart';

void main() {
  group('JobModel Tests', () {
    test('fromJson parses correctly with all fields present', () {
      final json = {
        'slug': 'test-slug',
        'title': 'Flutter Developer',
        'company_name': 'Google',
        'location': 'Mountain View, CA',
        'description': '<p>Write Flutter code.</p>',
        'url': 'https://google.com/jobs',
        'tags': ['Flutter', 'Dart'],
        'job_types': ['Full-time'],
        'remote': true,
        'created_at': 1780662636,
      };

      final job = JobModel.fromJson(json);

      expect(job.slug, 'test-slug');
      expect(job.title, 'Flutter Developer');
      expect(job.companyName, 'Google');
      expect(job.location, 'Mountain View, CA');
      expect(job.description, '<p>Write Flutter code.</p>');
      expect(job.url, 'https://google.com/jobs');
      expect(job.tags, ['Flutter', 'Dart']);
      expect(job.jobTypes, ['Full-time']);
      expect(job.remote, true);
      expect(job.createdAt, 1780662636);
    });

    test('fromJson handles null values with fallback defaults', () {
      final json = <String, dynamic>{};
      final job = JobModel.fromJson(json);

      expect(job.slug, '');
      expect(job.title, 'Untitled');
      expect(job.companyName, 'Unknown');
      expect(job.location, 'Remote');
      expect(job.description, '');
      expect(job.url, '');
      expect(job.tags, isEmpty);
      expect(job.jobTypes, isEmpty);
      expect(job.remote, false);
      expect(job.createdAt, 0);
    });

    test('timeAgo returns correct human readable formatting', () {
      final nowSeconds = DateTime.now().millisecondsSinceEpoch ~/ 1000;
      
      // 2 hours ago
      final job1 = JobModel(
        slug: '1',
        title: 'Title',
        companyName: 'Company',
        location: 'Location',
        description: '',
        url: '',
        tags: [],
        jobTypes: [],
        remote: false,
        createdAt: nowSeconds - (2 * 3600),
      );
      
      // 3 days ago
      final job2 = JobModel(
        slug: '2',
        title: 'Title',
        companyName: 'Company',
        location: 'Location',
        description: '',
        url: '',
        tags: [],
        jobTypes: [],
        remote: false,
        createdAt: nowSeconds - (3 * 24 * 3600),
      );

      expect(job1.timeAgo.contains('h ago') || job1.timeAgo == 'Just now', true);
      expect(job2.timeAgo.contains('d ago'), true);
    });
  });
}
