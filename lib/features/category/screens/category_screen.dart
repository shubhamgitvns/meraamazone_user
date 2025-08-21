import 'package:flutter/material.dart';
import 'package:flutter_sixvalley_ecommerce/common/basewidget/custom_image_widget.dart';
import 'package:flutter_sixvalley_ecommerce/features/category/domain/models/category_model.dart';
import 'package:flutter_sixvalley_ecommerce/features/product/controllers/product_controller.dart';
import 'package:flutter_sixvalley_ecommerce/features/product/screens/brand_and_category_product_screen.dart';
import 'package:flutter_sixvalley_ecommerce/localization/language_constrants.dart';
import 'package:flutter_sixvalley_ecommerce/features/category/controllers/category_controller.dart';
import 'package:flutter_sixvalley_ecommerce/theme/controllers/theme_controller.dart';
import 'package:flutter_sixvalley_ecommerce/utill/color_resources.dart';
import 'package:flutter_sixvalley_ecommerce/utill/custom_themes.dart';
import 'package:flutter_sixvalley_ecommerce/utill/dimensions.dart';
import 'package:flutter_sixvalley_ecommerce/common/basewidget/custom_app_bar_widget.dart';
import 'package:provider/provider.dart';

import '../../splash/controllers/splash_controller.dart';
import '../../splash/domain/models/config_model.dart';

class CategoryScreen extends StatefulWidget {
  final bool showBackButton;

  const CategoryScreen({super.key, this.showBackButton = true});

  @override
  State<CategoryScreen> createState() => _CategoryScreenState();
}

class _CategoryScreenState extends State<CategoryScreen> {
  Set<int> expandedIndexes = {}; // Track expanded categories

  @override
  void initState() {
    super.initState();
    final categoryController =
        Provider.of<CategoryController>(context, listen: false);
    if (categoryController.categoryList.isNotEmpty) {
      Provider.of<ProductController>(context, listen: false)
          .initBrandOrCategoryProductList(
        false,
        categoryController.categoryList[0].id.toString(),
        context,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
          title: getTranslated('CATEGORY', context),
          isBackButtonExist: widget.showBackButton),
      body: Consumer<CategoryController>(
        builder: (context, categoryProvider, child) {


          return categoryProvider.categoryList.isNotEmpty
              ? ListView.builder(
                  itemCount: categoryProvider.categoryList.length,
                  itemBuilder: (context, index) {
                    CategoryModel category =
                        categoryProvider.categoryList[index];
                    bool isExpanded = expandedIndexes.contains(index);
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          if (isExpanded) {
                            expandedIndexes.remove(index);
                          } else {
                            expandedIndexes.add(index);
                          }
                        });
                      },
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: Theme.of(context).highlightColor,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey[
                                  Provider.of<ThemeController>(context)
                                          .darkTheme
                                      ? 700
                                      : 200]!,
                              spreadRadius: 1,
                              blurRadius: 5,
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if (category.banner != null)
                              Container(
                                width: MediaQuery.of(context).size.width * 0.99,
                                height: 104,

                                decoration: BoxDecoration(
                                  border: Border.all(
                                    color: Theme.of(context)
                                        .primaryColor
                                        .withOpacity(0.125),
                                    width: 0.25,
                                  ),
                                  borderRadius: BorderRadius.circular(
                                      Dimensions.paddingSizeSmall),
                                  color: Theme.of(context)
                                      .primaryColor
                                      .withOpacity(0.125),
                                ),

                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(
                                      Dimensions.paddingSizeSmall),
                                  child: CustomImageWidget(

                                    image:
                                        '${Provider.of<SplashController>(context, listen: false).configModel!.baseUrls!.categoryBannerImageUrl}/${category.banner}',

                                  ),
                                ),
                              ),


                            if (isExpanded && category.subCategories != null)
                              ListView.builder(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemCount: category.subCategories!.length,
                                itemBuilder: (context, subIndex) {
                                  var subCategory =
                                      category.subCategories![subIndex];
                                  return InkWell(
                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (_) =>
                                              BrandAndCategoryProductScreen(
                                            isBrand: false,
                                            id: subCategory.id.toString(),
                                            name: subCategory.name,
                                          ),
                                        ),
                                      );
                                    },
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.all(10.0),
                                          child: Text(
                                            subCategory.name ??
                                                'Unknown Subcategory',
                                            style:
                                                const TextStyle(fontSize: 16),
                                          ),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.only(
                                              bottom: 12.0),
                                          child: Container(
                                            decoration: BoxDecoration(
                                              border: const Border(
                                                  bottom: BorderSide(
                                                      color: Colors.grey)),
                                              boxShadow: [
                                                BoxShadow(
                                                  color: Colors.grey[
                                                      Provider.of<ThemeController>(
                                                                  context)
                                                              .darkTheme
                                                          ? 700
                                                          : 200]!,
                                                  spreadRadius: 1,
                                                  blurRadius: 10,
                                                  offset: const Offset(0, 3),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  );


                                },
                              ),
                          ],
                        ),
                      ),
                    );
                  },
                )
              : const Center(
                  child: Text('No Categories Available'),
                );
        },
      ),
    );
  }
}

class CategoryItem extends StatelessWidget {
  final String? title;
  final String? icon;
  final bool isSelected;
  const CategoryItem(
      {super.key,
      required this.title,
      required this.icon,
      required this.isSelected});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 100,
      padding:
          const EdgeInsets.symmetric(vertical: Dimensions.paddingSizeSmall),
      margin: const EdgeInsets.symmetric(
          vertical: Dimensions.paddingSizeExtraSmall, horizontal: 2),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: isSelected ? ColorResources.getPrimary(context) : null),
      child: Center(
        child:
            Column(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
          Container(
              height: 50,
              width: 50,
              decoration: BoxDecoration(
                  border: Border.all(
                      width: 2,
                      color: isSelected
                          ? Theme.of(context).highlightColor
                          : Theme.of(context).hintColor),
                  borderRadius: BorderRadius.circular(10)),
              child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: CustomImageWidget(fit: BoxFit.cover, image: '$icon'))),
          Padding(
            padding: const EdgeInsets.symmetric(
                horizontal: Dimensions.paddingSizeExtraSmall),
            child: Text(title!,
                maxLines: 2,
                style: textRegular.copyWith(
                  fontSize: Dimensions.fontSizeSmall,
                  color: isSelected
                      ? Theme.of(context).highlightColor
                      : ColorResources.getTextTitle(context),
                ),
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center),
          ),
        ]),
      ),
    );
  }
}
