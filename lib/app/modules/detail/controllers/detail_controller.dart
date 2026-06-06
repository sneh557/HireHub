import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../core/theme/app_colors.dart';
import '../../../data/models/job_model.dart';
import '../../dashboard/controllers/dashboard_controller.dart';


class DetailController extends GetxController {
  final DashboardController _dashboardController = Get.find<DashboardController>();
  late final JobModel job;
  late final ScrollController scrollController;
  final RxBool isCollapsed = false.obs;

  @override
  void onInit() {
    super.onInit();
    scrollController = ScrollController();
    scrollController.addListener(() {
      if (scrollController.offset > 140) {
        if (!isCollapsed.value) isCollapsed.value = true;
      } else {
        if (isCollapsed.value) isCollapsed.value = false;
      }
    });

    if (Get.arguments is JobModel) {
      job = Get.arguments as JobModel;
    } else {
      // Fallback in case of null arguments to avoid crashes
      job = JobModel(
        slug: '',
        title: 'Unknown Position',
        companyName: 'Unknown Company',
        location: 'Remote',
        description: '<p>No description available.</p>',
        url: '',
        tags: [],
        jobTypes: [],
        remote: true,
        createdAt: 0,
      );
    }
  }

  @override
  void onClose() {
    scrollController.dispose();
    super.onClose();
  }

  bool get isBookmarked => _dashboardController.bookmarkedSlugs.contains(job.slug);

  void toggleBookmark() {
    _dashboardController.toggleBookmark(job.slug);
  }

  Future<void> launchApplyUrl() async {
    HapticFeedback.lightImpact();
    if (job.url.isEmpty) {
      _showErrorSnackbar('No application URL provided for this job.');
      return;
    }

    final Uri uri = Uri.parse(job.url);
    try {
      final bool launched = await launchUrl(uri, mode: LaunchMode.externalApplication);
      if (!launched) {
        _showErrorSnackbar('Could not launch the browser to apply. Please check your system configuration.');
      }
    } catch (e) {
      _showErrorSnackbar('An error occurred while launching application link: $e');
    }
  }

  void _showErrorSnackbar(String msg) {
    Get.snackbar(
      'Application Error',
      msg,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: AppColors.error,
      colorText: AppColors.textPrimary,
      borderRadius: 16,
      margin: const EdgeInsets.all(16),
      icon: const Icon(Icons.error_outline, color: Colors.white),
      duration: const Duration(seconds: 4),
    );
  }
}
