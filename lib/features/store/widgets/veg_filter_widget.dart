import 'package:sixam_mart_store/features/store/controllers/store_controller.dart';
import 'package:sixam_mart_store/features/splash/controllers/splash_controller.dart';
import 'package:sixam_mart_store/util/dimensions.dart';
import 'package:sixam_mart_store/util/styles.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class VegFilterWidget extends StatelessWidget {
  final String? type;
  final Function(String value)? onSelected;
  const VegFilterWidget(
      {super.key, required this.type, required this.onSelected});

  @override
  Widget build(BuildContext context) {
    return (Get.find<SplashController>().configModel!.toggleVegNonVeg! &&
            Get.find<SplashController>()
                .configModel!
                .moduleConfig!
                .module!
                .vegNonVeg!)
        ? Container(
            height: 40,
            margin: const EdgeInsets.symmetric(
                vertical: Dimensions.paddingSizeSmall),
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: Get.find<StoreController>().itemTypeList.length,
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.symmetric(
                  horizontal: Dimensions.paddingSizeDefault),
              itemBuilder: (context, index) {
                String itemType =
                    Get.find<StoreController>().itemTypeList[index];
                bool isSelected = itemType == type;

                return Padding(
                  padding:
                      const EdgeInsets.only(right: Dimensions.paddingSizeSmall),
                  child: InkWell(
                    onTap: () => onSelected!(itemType),
                    splashColor: Colors.transparent,
                    highlightColor: Colors.transparent,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: Dimensions.paddingSizeLarge),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        borderRadius:
                            BorderRadius.circular(Dimensions.radiusExtraLarge),
                        color: isSelected
                            ? Theme.of(context).primaryColor
                            : Theme.of(context).cardColor,
                        border: Border.all(
                          color: isSelected
                              ? Theme.of(context).primaryColor
                              : Theme.of(context)
                                  .disabledColor
                                  .withOpacity(0.1),
                          width: 1,
                        ),
                        boxShadow: isSelected
                            ? [
                                BoxShadow(
                                  color: Theme.of(context)
                                      .primaryColor
                                      .withOpacity(0.2),
                                  blurRadius: 8,
                                  offset: const Offset(0, 4),
                                )
                              ]
                            : [],
                      ),
                      child: Text(
                        itemType.tr,
                        style: robotoMedium.copyWith(
                          fontSize: Dimensions.fontSizeSmall,
                          color: isSelected
                              ? Colors.white
                              : Theme.of(context).disabledColor,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          )
        : const SizedBox();
  }
}
