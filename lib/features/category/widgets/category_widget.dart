import 'package:flutter/material.dart';
import 'package:flutter_sixvalley_ecommerce/common/basewidget/custom_image_widget.dart';
import 'package:flutter_sixvalley_ecommerce/features/category/domain/models/category_model.dart';
import 'package:flutter_sixvalley_ecommerce/utill/color_resources.dart';
import 'package:flutter_sixvalley_ecommerce/utill/custom_themes.dart';
import 'package:flutter_sixvalley_ecommerce/utill/dimensions.dart';
import 'package:provider/provider.dart';

import '../../splash/controllers/splash_controller.dart';

class CategoryWidget extends StatelessWidget {
  final CategoryModel category;
  final int index;
  final int length;

  const CategoryWidget({
    super.key,
    required this.category,
    required this.index,
    required this.length,
  });

  @override
  Widget build(BuildContext context) {
    String categoryBannerUrl =

        '${Provider.of<SplashController>(context, listen: false).configModel!.baseUrls!.categoryBannerImageUrl}/${category.banner}';


    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Column(
        children: [
          Container(
            height: MediaQuery.of(context).size.width / 3,
            width: MediaQuery.of(context).size.width / 3,
            decoration: BoxDecoration(
              border: Border.all(
                color: Theme.of(context).primaryColor.withOpacity(0.125),
                width: 0.25,
              ),
              borderRadius: BorderRadius.circular(Dimensions.paddingSizeSmall),
              color: Theme.of(context).primaryColor.withOpacity(0.125),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(Dimensions.paddingSizeSmall),
              child: CustomImageWidget(
                image: category.imageFullUrl?.path ?? '',

              ),
            ),
          ),
          const SizedBox(height: Dimensions.paddingSizeExtraSmall),
          Center(
            child: SizedBox(
              width: MediaQuery.of(context).size.width / 6.5,
              child: Text(
                category.name ?? '',
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: textRegular.copyWith(
                  fontSize: Dimensions.fontSizeSmall,
                  color: ColorResources.getTextTitle(context),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
