// class BannersWidget extends StatelessWidget {
//   const BannersWidget({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         Consumer<BannerController>(
//           builder: (context, bannerProvider, child) {
//             double width = MediaQuery.of(context).size.width;
//             return Stack(
//               children: [
//                 bannerProvider.mainBannerList != null
//                     ? bannerProvider.mainBannerList!.isNotEmpty
//                         ? SizedBox(
//                             height: width * 0.8,
//                             width: width,
//                             child: Column(
//                               children: [
//                                 SizedBox(
//                                   height: 250,
//                                   width: width,
//                                   child: CarouselSlider.builder(
//                                     options: CarouselOptions(
//                                         aspectRatio: 4 / 1,
//                                         viewportFraction: 1,
//                                         autoPlay: true,
//                                         pauseAutoPlayOnTouch: true,
//                                         pauseAutoPlayOnManualNavigate: true,
//                                         pauseAutoPlayInFiniteScroll: true,
//                                         enlargeFactor: .2,
//                                         enlargeCenterPage: true,
//                                         disableCenter: true,
//                                         onPageChanged: (index, reason) {
//                                           Provider.of<BannerController>(context,
//                                                   listen: false)
//                                               .setCurrentIndex(index);
//                                         }),
//                                     itemCount: bannerProvider
//                                             .mainBannerList!.isEmpty
//                                         ? 1
//                                         : bannerProvider.mainBannerList?.length,
//                                     itemBuilder: (context, index, _) {
//                                       return InkWell(
//                                         onTap: () {
//                                           if (bannerProvider
//                                                   .mainBannerList![index]
//                                                   .resourceId !=
//                                               null) {
//                                             bannerProvider.clickBannerRedirect(
//                                                 context,
//                                                 bannerProvider
//                                                     .mainBannerList![index]
//                                                     .resourceId,
//                                                 bannerProvider
//                                                             .mainBannerList![
//                                                                 index]
//                                                             .resourceType ==
//                                                         'product'
//                                                     ? bannerProvider
//                                                         .mainBannerList![index]
//                                                         .product
//                                                     : null,
//                                                 bannerProvider
//                                                     .mainBannerList![index]
//                                                     .resourceType);
//                                           }
//                                         },
//                                         child: ClipRRect(
//                                           borderRadius: BorderRadius.circular(
//                                               Dimensions.paddingSizeLarge),
//                                           child: Container(
//                                               decoration: BoxDecoration(
//                                                   borderRadius:
//                                                       BorderRadius.circular(
//                                                           Dimensions
//                                                               .paddingSizeLarge),
//                                                   color: Provider.of<ThemeController>(
//                                                               context,
//                                                               listen: false)
//                                                           .darkTheme
//                                                       ? Theme.of(context)
//                                                           .primaryColor
//                                                           .withValues(alpha: .1)
//                                                       : Theme.of(context)
//                                                           .primaryColor
//                                                           .withValues(
//                                                               alpha: .05)),
//                                               child: CustomImageWidget(
//                                                   image: '${bannerProvider.mainBannerList?[index].photoFullUrl?.path}')),
//                                         ),
//                                       );
//                                     },
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           )
//                         : const SizedBox()
//                     : const BannerShimmer(),
//                 if (bannerProvider.mainBannerList != null &&
//                     bannerProvider.mainBannerList!.isNotEmpty)
//                   Positioned(
//                     bottom: 0,
//                     left: 0,
//                     right: 0,
//                     child: Row(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         Container(
//                           height: 7,
//                           width: 7,
//                           margin: const EdgeInsets.symmetric(horizontal: 5.0),
//                           decoration: BoxDecoration(
//                             color: Theme.of(context)
//                                 .primaryColor
//                                 .withValues(alpha: 0.2),
//                             shape: BoxShape.circle,
//                           ),
//                         ),
//                         Row(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           children:
//                               bannerProvider.mainBannerList!.map((banner) {
//                             int index =
//                                 bannerProvider.mainBannerList!.indexOf(banner);
//                             return index == bannerProvider.currentIndex
//                                 ? Container(
//                                     padding: const EdgeInsets.symmetric(
//                                         horizontal: 10, vertical: 3),
//                                     margin: const EdgeInsets.symmetric(
//                                         horizontal: 6.0),
//                                     decoration: BoxDecoration(
//                                         color: Theme.of(context).primaryColor,
//                                         borderRadius:
//                                             BorderRadius.circular(50)),
//                                     child: Text(
//                                       "${bannerProvider.mainBannerList!.indexOf(banner) + 1}/ ${bannerProvider.mainBannerList!.length}",
//                                       style: const TextStyle(
//                                           color: Colors.white, fontSize: 12),
//                                     ),
//                                   )
//                                 : const SizedBox();
//                           }).toList(),
//                         ),
//                         Container(
//                           height: 7,
//                           width: 7,
//                           margin: const EdgeInsets.symmetric(horizontal: 5.0),
//                           decoration: BoxDecoration(
//                             color: Theme.of(context)
//                                 .primaryColor
//                                 .withValues(alpha: 0.2),
//                             shape: BoxShape.circle,
//                           ),
//                         )
//                       ],
//                     ),
//                   ),
//               ],
//             );
//           },
//         ),
//         const SizedBox(height: 5),
//       ],
//     );
//   }
// }

import 'dart:async';

import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_sixvalley_ecommerce/features/banner/controllers/banner_controller.dart';
import 'package:flutter_sixvalley_ecommerce/features/banner/widgets/banner_shimmer.dart';
import 'package:flutter_sixvalley_ecommerce/theme/controllers/theme_controller.dart';
import 'package:flutter_sixvalley_ecommerce/utill/dimensions.dart';
import 'package:provider/provider.dart';

import '../domain/models/banner_model.dart';

class BannersWidget extends StatefulWidget {
  const BannersWidget({super.key});

  @override
  State<BannersWidget> createState() => _BannersWidgetState();
}

class _BannersWidgetState extends State<BannersWidget> {
  final List<ImageProvider> _preloadedImages = [];
  bool _imagesPreloaded = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _preloadAllBannerImages();
  }

  Future<void> _preloadAllBannerImages() async {
    final bannerProvider =
        Provider.of<BannerController>(context, listen: false);

    if (bannerProvider.mainBannerList == null ||
        bannerProvider.mainBannerList!.isEmpty) {
      return;
    }

    _preloadedImages.clear();

    // Preload all images into memory
    for (final banner in bannerProvider.mainBannerList!) {
      if (banner.photoFullUrl?.path != null) {
        final image = NetworkImage("${banner.photoFullUrl!.path}");
        _preloadedImages.add(image);

        // Force load the image into cache
        final completer = Completer<void>();
        image.resolve(ImageConfiguration()).addListener(
              ImageStreamListener(
                (_, __) => completer.complete(),
                onError: (e, stack) => completer.complete(),
              ),
            );
        await completer.future;
      }
    }

    if (mounted) {
      setState(() => _imagesPreloaded = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Consumer<BannerController>(
          builder: (context, bannerProvider, child) {
            final width = MediaQuery.of(context).size.width;
            final themeController =
                Provider.of<ThemeController>(context, listen: false);

            return Stack(
              children: [
                // Banner Carousel
                if (bannerProvider.mainBannerList == null)
                  const BannerShimmer()
                else if (bannerProvider.mainBannerList!.isEmpty)
                  const SizedBox()
                else
                  SizedBox(
                      height: 250,
                      width: width,
                      child: _imagesPreloaded
                          ? CarouselSlider.builder(
                              options: CarouselOptions(
                                aspectRatio: 4 / 1,
                                viewportFraction: 1,
                                autoPlay: true,
                                pauseAutoPlayOnTouch: true,
                                pauseAutoPlayOnManualNavigate: true,
                                pauseAutoPlayInFiniteScroll: true,
                                enlargeFactor: 0.2,
                                enlargeCenterPage: true,
                                disableCenter: true,
                                onPageChanged: (index, reason) {
                                  bannerProvider.setCurrentIndex(index);
                                },
                              ),
                              itemCount: bannerProvider.mainBannerList!.length,
                              itemBuilder: (context, index, _) {
                                final banner =
                                    bannerProvider.mainBannerList![index];
                                return InkWell(
                                  onTap: () => _handleBannerTap(
                                      context, bannerProvider, banner),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(
                                        Dimensions.paddingSizeLarge),
                                    child: Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(
                                            Dimensions.paddingSizeLarge),
                                        color: themeController.darkTheme
                                            ? Theme.of(context)
                                                .primaryColor
                                                .withOpacity(0.1)
                                            : Theme.of(context)
                                                .primaryColor
                                                .withOpacity(0.05),
                                      ),
                                      child: Image(
                                        image: _preloadedImages[index],
                                        fit: BoxFit.cover,
                                        loadingBuilder:
                                            (context, child, progress) {
                                          return progress == null
                                              ? child
                                              : Container(
                                                  color: Colors.grey[200]);
                                        },
                                        errorBuilder:
                                            (context, error, stackTrace) {
                                          return Container(
                                            color: Colors.grey[300],
                                            child: const Icon(Icons.error),
                                          );
                                        },
                                      ),
                                    ),
                                  ),
                                );
                              },
                            )
                          : const Center(child: CircularProgressIndicator())),

                // Page Indicator
                if (bannerProvider.mainBannerList != null &&
                    bannerProvider.mainBannerList!.isNotEmpty)
                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: _buildPageIndicator(context, bannerProvider),
                  ),
              ],
            );
          },
        ),
        const SizedBox(height: 5),
      ],
    );
  }

  void _handleBannerTap(BuildContext context, BannerController bannerProvider,
      BannerModel banner) {
    if (banner.resourceId != null) {
      bannerProvider.clickBannerRedirect(
        context,
        banner.resourceId,
        banner.resourceType == 'product' ? banner.product : null,
        banner.resourceType,
      );
    }
  }

  Widget _buildPageIndicator(
      BuildContext context, BannerController bannerProvider) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          height: 7,
          width: 7,
          margin: const EdgeInsets.symmetric(horizontal: 5.0),
          decoration: BoxDecoration(
            color: Theme.of(context).primaryColor.withOpacity(0.2),
            shape: BoxShape.circle,
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: bannerProvider.mainBannerList!.map((banner) {
            final index = bannerProvider.mainBannerList!.indexOf(banner);
            return index == bannerProvider.currentIndex
                ? Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                    margin: const EdgeInsets.symmetric(horizontal: 6.0),
                    decoration: BoxDecoration(
                      color: Theme.of(context).primaryColor,
                      borderRadius: BorderRadius.circular(50),
                    ),
                    child: Text(
                      "${index + 1}/${bannerProvider.mainBannerList!.length}",
                      style: const TextStyle(color: Colors.white, fontSize: 12),
                    ),
                  )
                : const SizedBox();
          }).toList(),
        ),
        Container(
          height: 7,
          width: 7,
          margin: const EdgeInsets.symmetric(horizontal: 5.0),
          decoration: BoxDecoration(
            color: Theme.of(context).primaryColor.withOpacity(0.2),
            shape: BoxShape.circle,
          ),
        ),
      ],
    );
  }
}
