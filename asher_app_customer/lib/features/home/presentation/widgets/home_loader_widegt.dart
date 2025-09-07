// helpers/shimmer_helper.dart
import 'package:asher_app_customer/core/helpers/shimmer_helper.dart';
import 'package:flutter/material.dart';





class HeaderSliderShimmer extends StatelessWidget {
  const HeaderSliderShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: Colors.grey[300],
        borderRadius: BorderRadius.circular(20),
      ),
      child: AspectRatio(
        aspectRatio: 3 / 2,
      ),
    );
  }
}

class MiddleCarouselShimmer extends StatelessWidget {
  const MiddleCarouselShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(left: 10),
      decoration: BoxDecoration(
        color: Colors.grey[300],
        borderRadius: BorderRadius.circular(20),
      ),
    );
  }
}

class HomeLoadingWidget extends StatelessWidget {
  const HomeLoadingWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          
          // Header Sliders Shimmer
          _buildHeaderSlidersShimmer(),
          
          // Search Bar Shimmer
          _buildSearchBarShimmer(),
          
          // "اخترنا لك" Section Shimmer
          _buildChosenForYouShimmer(),
          
          // Additional sections can be added here
          _buildCategoriesShimmer(),
          _buildPopularRestaurantsShimmer(),
        ],
      ),
    );
  }

  Widget _buildHeaderSlidersShimmer() {
    return Container(
      margin: const EdgeInsets.only(top: 13),
      height: 200,
      child: PageView.builder(
        itemCount: 3,
        itemBuilder: (context, index) {
          return const HeaderSliderShimmer();
        },
      ),
    );
  }

  Widget _buildSearchBarShimmer() {
    return Container(
      height: 50,
      margin: const EdgeInsets.only(right: 20, left: 20, top: 30, bottom: 20),
      decoration: BoxDecoration(
        color: Colors.grey[300],
        borderRadius: BorderRadius.circular(5),
      ),
    );
  }

  Widget _buildChosenForYouShimmer() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      padding: const EdgeInsets.only(right: 10, top: 10, bottom: 20),
      margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        textDirection: TextDirection.rtl,
        children: [
          ShimmerHelper.buildBasicShimmer(
            width: 100,
            height: 24,
            borderRadius: 4,
          ),
          const SizedBox(height: 15),
          SizedBox(
            height: 250,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: 5,
              itemBuilder: (context, index) {
                return Container(
                  width: 220,
                  margin: const EdgeInsets.only(left: 10),
                  child: const MiddleCarouselShimmer(),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoriesShimmer() {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        textDirection: TextDirection.rtl,
        children: [
          ShimmerHelper.buildBasicShimmer(
            width: 120,
            height: 20,
            borderRadius: 4,
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 100,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: 6,
              itemBuilder: (context, index) {
                return Container(
                  width: 80,
                  margin: const EdgeInsets.only(left: 12),
                  child: Column(
                    children: [
                      ShimmerHelper.buildBasicShimmer(
                        width: 60,
                        height: 60,
                        borderRadius: 30,
                      ),
                      const SizedBox(height: 8),
                      ShimmerHelper.buildBasicShimmer(
                        width: 50,
                        height: 12,
                        borderRadius: 4,
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPopularRestaurantsShimmer() {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        textDirection: TextDirection.rtl,
        children: [
          ShimmerHelper.buildBasicShimmer(
            width: 150,
            height: 20,
            borderRadius: 4,
          ),
          const SizedBox(height: 16),
          Column(
            children: List.generate(
              3,
              (index) => Container(
                margin: const EdgeInsets.only(bottom: 16),
                child: Row(
                  textDirection: TextDirection.rtl,
                  children: [
                    ShimmerHelper.buildBasicShimmer(
                      width: 80,
                      height: 80,
                      borderRadius: 8,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        textDirection: TextDirection.rtl,
                        children: [
                          ShimmerHelper.buildBasicShimmer(
                            width: double.infinity,
                            height: 18,
                            borderRadius: 4,
                          ),
                          const SizedBox(height: 8),
                          ShimmerHelper.buildBasicShimmer(
                            width: 100,
                            height: 14,
                            borderRadius: 4,
                          ),
                          const SizedBox(height: 8),
                          ShimmerHelper.buildBasicShimmer(
                            width: double.infinity,
                            height: 14,
                            borderRadius: 4,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}