import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart_store/common/widgets/custom_asset_image_widget.dart';
import 'package:sixam_mart_store/common/widgets/custom_button_widget.dart';
import 'package:sixam_mart_store/features/language/controllers/language_controller.dart';
import 'package:sixam_mart_store/helper/route_helper.dart';
import 'package:sixam_mart_store/util/dimensions.dart';
import 'package:sixam_mart_store/util/images.dart';
import 'package:sixam_mart_store/util/styles.dart';

class AdsSectionWidget extends StatelessWidget {
  const AdsSectionWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              height: 170,
              padding: const EdgeInsets.all(3),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(Dimensions.radiusLarge),
                color: Theme.of(context).cardColor,
                boxShadow: const [
                  BoxShadow(
                      color: Colors.black12, spreadRadius: 0, blurRadius: 5)
                ],
              ),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(Dimensions.radiusLarge),
                  color: Theme.of(context).primaryColor.withValues(alpha: 0.1),
                ),
                padding: const EdgeInsets.all(Dimensions.paddingSizeDefault),
                child: Row(children: [
                  Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('want_to_get_highlighted'.tr,
                            style: robotoBold.copyWith(
                                fontSize: Dimensions.fontSizeLarge)),
                        const SizedBox(height: Dimensions.paddingSizeSmall),
                        Text(
                          'in_the_customer_app_and_websites'.tr,
                          textAlign: TextAlign.center,
                          style: robotoRegular.copyWith(
                              fontSize: Dimensions.fontSizeDefault,
                              color: Theme.of(context)
                                  .textTheme
                                  .bodyLarge!
                                  .color!
                                  .withValues(alpha: 0.7)),
                        ),
                        const SizedBox(height: Dimensions.paddingSizeSmall),
                      ]),
                ]),
              ),
            ),
            PositionedDirectional(
              top: 3,
              end: 3,
              child: Transform.scale(
                scaleX: Get.find<LocalizationController>().isLtr
                    ? 1
                    : -1, // mirror horizontally
                child: const CustomAssetImageWidget(
                  Images.adsRoundShape,
                  height: 100,
                  width: 100,
                  color: Colors.white,
                ),
              ),
            ),
            PositionedDirectional(
              bottom: 3,
              start: 3,
              child: Transform.scale(
                scaleX: Get.find<LocalizationController>().isLtr
                    ? 1
                    : -1, // mirror horizontally
                child: const CustomAssetImageWidget(
                  Images.adsCurveShape,
                  height: 100,
                  width: 100,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
        PositionedDirectional(
          bottom: 15,
          start: 15,
          width: 120,
          child: CustomButtonWidget(
            buttonText: 'create_ads'.tr,
            fontWeight: FontWeight.w500,
            fontSize: Dimensions.fontSizeDefault,
            onPressed: () {
              Get.toNamed(RouteHelper.getCreateAdvertisementRoute());
            },
          ),
        ),
        const PositionedDirectional(
          top: 30,
          end: 15,
          child: CustomAssetImageWidget(Images.adsImage, height: 85, width: 98),
        ),
      ],
    );
  }
}
