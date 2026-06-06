import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../../../data/models/job_model.dart';
import '../../../data/services/job_service.dart';

class DashboardController extends GetxController {
  final JobService _jobService = JobService();

  final RxList<JobModel> allJobs = <JobModel>[].obs;
  final RxList<JobModel> filteredJobs = <JobModel>[].obs;
  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;
  final RxString searchQuery = ''.obs;
  final RxString selectedFilter = 'All'.obs;
  final RxSet<String> bookmarkedSlugs = <String>{}.obs;

  // Scroll to top
  late final ScrollController scrollController;
  final RxBool showScrollToTop = false.obs;

  @override
  void onInit() {
    super.onInit();

    scrollController = ScrollController();
    scrollController.addListener(_onScroll);

    fetchJobs();

    // Debounce search input changes by 300 milliseconds
    debounce(
      searchQuery,
      (_) => _filterJobsList(),
      time: const Duration(milliseconds: 300),
    );
  }

  @override
  void onClose() {
    scrollController.removeListener(_onScroll);
    scrollController.dispose();
    super.onClose();
  }

  void _onScroll() {
    if (scrollController.offset > 300) {
      if (!showScrollToTop.value) showScrollToTop.value = true;
    } else {
      if (showScrollToTop.value) showScrollToTop.value = false;
    }
  }

  void scrollToTop() {
    HapticFeedback.lightImpact();
    scrollController.animateTo(
      0,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeOutCubic,
    );
  }

  Future<void> fetchJobs() async {
    isLoading.value = true;
    errorMessage.value = '';
    try {
      final jobs = await _jobService.fetchJobs();
      allJobs.assignAll(jobs);
      _filterJobsList();
    } catch (e) {
      errorMessage.value = e.toString().replaceFirst('Exception: ', '');
      allJobs.clear();
      filteredJobs.clear();
    } finally {
      isLoading.value = false;
    }
  }

  void search(String query) {
    searchQuery.value = query;
  }

  void setFilter(String filter) {
    selectedFilter.value = filter;
    _filterJobsList();
  }

  void toggleBookmark(String slug) {
    HapticFeedback.lightImpact();
    if (bookmarkedSlugs.contains(slug)) {
      bookmarkedSlugs.remove(slug);
    } else {
      bookmarkedSlugs.add(slug);
    }
  }

  void _filterJobsList() {
    final query = searchQuery.value.trim().toLowerCase();
    final filter = selectedFilter.value;

    var temp = allJobs.where((job) {
      // 1. Search filter by title or company
      final matchesQuery = query.isEmpty ||
          job.title.toLowerCase().contains(query) ||
          job.companyName.toLowerCase().contains(query);

      if (!matchesQuery) return false;

      // 2. Chip filter category
      if (filter == 'All') {
        return true;
      } else if (filter == 'Remote') {
        return job.remote;
      } else {
        final filterLower = filter.toLowerCase().replaceAll('-', ' ');
        final inJobTypes = job.jobTypes.any(
          (t) => t.toLowerCase().replaceAll('-', ' ').contains(filterLower),
        );
        final inTags = job.tags.any(
          (t) => t.toLowerCase().replaceAll('-', ' ').contains(filterLower),
        );
        return inJobTypes || inTags;
      }
    }).toList();

    filteredJobs.assignAll(temp);
  }
}
