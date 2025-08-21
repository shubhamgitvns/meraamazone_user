import 'package:flutter/material.dart';
import 'package:flutter_sixvalley_ecommerce/features/cart/controllers/cart_controller.dart';
import 'package:flutter_sixvalley_ecommerce/helper/responsive_helper.dart';
import 'package:flutter_sixvalley_ecommerce/localization/language_constrants.dart';
import 'package:flutter_sixvalley_ecommerce/utill/color_resources.dart';
import 'package:flutter_sixvalley_ecommerce/utill/custom_themes.dart';
import 'package:flutter_sixvalley_ecommerce/utill/dimensions.dart';
import 'package:provider/provider.dart';

class CustomMenuWidget extends StatelessWidget {
  final bool isSelected;
  final String name;
  final String icon;
  final bool showCartCount;
  final VoidCallback onTap;

  const CustomMenuWidget({
    super.key, required this.isSelected,
    required this.name, required this.icon,
    required this.onTap, this.showCartCount = false,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      highlightColor: Colors.transparent,
      hoverColor: Colors.transparent,
      onTap: onTap,
      child: Padding(padding: const EdgeInsets.fromLTRB(0,7,0,7),
        child: SizedBox(width: isSelected ? 70 : 50, child: Column(crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center, mainAxisSize: MainAxisSize.min, children: [

            Stack(children: [
              Image.asset(
                icon, color: isSelected? Theme.of(context).primaryColor : Theme.of(context).hintColor,
                width: Dimensions.menuIconSize, height: Dimensions.menuIconSize,
              ),

              if(showCartCount) Positioned.fill(child: Container(
                transform: Matrix4.translationValues(5, -3, 0),
                child: Align(
                  alignment: Alignment.topRight,
                  child: Consumer<CartController>(builder: (context, cart, child) {
                    return CircleAvatar(
                        radius: ResponsiveHelper.isTab(context)? 10 :  7,
                        backgroundColor: ColorResources.red,
                        child:
                        Text(cart.cartList.length.toString(), style: titilliumSemiBold.copyWith(
                          color: ColorResources.white,
                          fontSize: Dimensions.fontSizeExtraSmall,
                        ))
                    );
                  }),
                ),
              )),

            ]),

            isSelected ?
            Text(getTranslated(name, context)!, maxLines: 1, overflow: TextOverflow.visible,
                style: titleRegular.copyWith(color:  Theme.of(context).primaryColor,fontSize: 12)) :

            Text(getTranslated(name, context)!, maxLines: 1, overflow: TextOverflow.visible,
                style: textRegular.copyWith(color: Theme.of(context).hintColor,fontSize: 11)),

            if(isSelected)
              Container(width: 5,height: 3,
                decoration: BoxDecoration(color: Theme.of(context).primaryColor,
                    borderRadius: BorderRadius.circular(Dimensions.paddingSizeDefault)))
          ],
        )),
      ),
    );
  }

}