import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:get/get.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../controllers/detail_controller.dart';
import '../widgets/apply_button.dart';
import '../widgets/detail_header.dart';

class DetailView extends GetView<DetailController> {
  const DetailView({super.key});

  @override
  Widget build(BuildContext context) {
    final job = controller.job;
    final String firstJobType = job.jobTypes.isNotEmpty ? job.jobTypes.first : 'Full-time position';

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          // Main content scrollable view
          Positioned.fill(
            child: CustomScrollView(
              controller: controller.scrollController,
              physics: const BouncingScrollPhysics(),
              slivers: [
                // Premium SliverAppBar with gradient background and header details
                SliverAppBar(
                  pinned: true,
                  expandedHeight: 340.0,
                  toolbarHeight: 72.0,
                  backgroundColor: AppColors.background,
                  scrolledUnderElevation: 0,
                  automaticallyImplyLeading: false,
                  leadingWidth: 76,
                  leading: Padding(
                    padding: const EdgeInsets.only(left: 16.0),
                    child: Center(
                      child: _buildGlassButton(
                        icon: Icons.arrow_back,
                        onTap: () {
                          HapticFeedback.lightImpact();
                          Get.back();
                        },
                      ),
                    ),
                  ),
                  actions: [
                    Padding(
                      padding: const EdgeInsets.only(right: 16.0),
                      child: Center(
                        child: Obx(() {
                          return _buildGlassButton(
                            icon: controller.isBookmarked ? Icons.favorite : Icons.favorite_border,
                            iconColor: controller.isBookmarked ? AppColors.heartActive : null,
                            onTap: () {
                              controller.toggleBookmark();
                            },
                          );
                        }),
                      ),
                    ),
                  ],
                  title: Obx(() {
                    return AnimatedOpacity(
                      duration: const Duration(milliseconds: 200),
                      opacity: controller.isCollapsed.value ? 1.0 : 0.0,
                      child: Text(
                        job.title,
                        style: AppTextStyles.title.copyWith(
                          fontSize: 16,
                          color: Colors.white,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    );
                  }),
                  centerTitle: true,
                  flexibleSpace: FlexibleSpaceBar(
                    background: Stack(
                      fit: StackFit.expand,
                      children: [
                        Container(color: AppColors.background),
                        // Purple -> Lime gradient overlay
                        Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                AppColors.secondary.withValues(alpha: 0.35),
                                AppColors.primary.withValues(alpha: 0.04),
                              ],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                          ),
                        ),
                        // Bottom shadow transition
                        Container(
                          decoration: const BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                Colors.transparent,
                                AppColors.background,
                              ],
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                            ),
                          ),
                        ),
                        // Details overlay
                        Padding(
                          padding: EdgeInsets.fromLTRB(
                            20.0,
                            MediaQuery.of(context).padding.top + 72.0 + 16.0,
                            20.0,
                            20.0,
                          ),
                          child: DetailHeader(job: job),
                        ),
                      ],
                    ),
                  ),
                ),

                // Body content details
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(20.0, 24.0, 20.0, 110.0),
                  sliver: SliverList(
                    delegate: SliverChildListDelegate([
                      // Info Row
                      _buildInfoCardsRow(),
                      const SizedBox(height: 32),

                      // About this role Title
                      Text(
                        'About this role',
                        style: AppTextStyles.title.copyWith(
                          fontSize: 20,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 16),

                      // HTML description parser
                      Html(
                        data: job.description,
                        style: {
                          "body": Style(
                            color: AppColors.textSecondary,
                            fontFamily: 'Inter',
                            fontSize: FontSize(14),
                            lineHeight: const LineHeight(1.6),
                            margin: Margins.zero,
                          ),
                          "p": Style(
                            color: AppColors.textSecondary,
                            fontFamily: 'Inter',
                            fontSize: FontSize(14),
                            lineHeight: const LineHeight(1.6),
                            margin: Margins.only(bottom: 16),
                          ),
                          "h1": Style(
                            color: AppColors.textPrimary,
                            fontFamily: 'Space Grotesk',
                            fontSize: FontSize(20),
                            fontWeight: FontWeight.bold,
                          ),
                          "h2": Style(
                            color: AppColors.textPrimary,
                            fontFamily: 'Space Grotesk',
                            fontSize: FontSize(18),
                            fontWeight: FontWeight.bold,
                          ),
                          "ul": Style(
                            margin: Margins.only(bottom: 16, left: 12),
                          ),
                          "li": Style(
                            color: AppColors.textSecondary,
                            fontFamily: 'Inter',
                            fontSize: FontSize(14),
                            lineHeight: const LineHeight(1.6),
                            margin: Margins.only(bottom: 12),
                          ),
                          "a": Style(
                            color: AppColors.primary,
                            textDecoration: TextDecoration.underline,
                          ),
                        },
                      ),
                      const SizedBox(height: 32),

                      // Tags wrap
                      _buildTagsWrap(),
                    ]),
                  ),
                ),
              ],
            ),
          ),

          // Pinned Floating Apply Bar at bottom
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: ApplyButton(
              jobType: firstJobType,
              onTap: () => controller.launchApplyUrl(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGlassButton({
    required IconData icon,
    required VoidCallback onTap,
    Color? iconColor,
  }) {
    return ClipOval(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.08),
            shape: BoxShape.circle,
            border: Border.all(color: Colors.white.withValues(alpha: 0.15), width: 1),
          ),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: onTap,
              child: Icon(
                icon,
                color: iconColor ?? AppColors.textPrimary,
                size: 20,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInfoCard({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Container(
      width: 112,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: AppColors.primary, size: 20),
          const SizedBox(height: 8),
          Text(
            label.toUpperCase(),
            style: AppTextStyles.caption.copyWith(
              fontSize: 9,
              color: AppColors.textMuted,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: AppTextStyles.body.copyWith(
              color: AppColors.textPrimary,
              fontWeight: FontWeight.bold,
              fontSize: 12,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  Widget _buildInfoCardsRow() {
    final job = controller.job;
    final String typeText = job.jobTypes.isNotEmpty ? job.jobTypes.first : 'Full-time';

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      physics: const BouncingScrollPhysics(),
      child: Row(
        children: [
          _buildInfoCard(
            icon: Icons.work_outline,
            label: 'Job Type',
            value: typeText,
          ),
          const SizedBox(width: 10),
          _buildInfoCard(
            icon: Icons.place_outlined,
            label: 'Location',
            value: job.remote ? 'Remote' : 'On-Site',
          ),
          const SizedBox(width: 10),
          _buildInfoCard(
            icon: Icons.calendar_today_outlined,
            label: 'Posted',
            value: job.timeAgo,
          ),
        ],
      ),
    );
  }

  Widget _buildTagsWrap() {
    final job = controller.job;
    final allTags = {...job.jobTypes, ...job.tags}.toList();

    if (allTags.isEmpty) return const SizedBox();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'TAGS',
          style: AppTextStyles.caption.copyWith(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.0,
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: allTags.map((tag) {
            return Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: AppColors.surfaceVariant,
                borderRadius: BorderRadius.circular(999),
                border: Border.all(color: AppColors.border, width: 1),
              ),
              child: Text(
                tag,
                style: AppTextStyles.body.copyWith(
                  color: AppColors.textSecondary,
                  fontSize: 12,
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}
