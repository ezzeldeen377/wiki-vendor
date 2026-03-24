import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart_store/common/widgets/custom_asset_image_widget.dart';
import 'package:sixam_mart_store/common/widgets/custom_button_widget.dart';
import 'package:sixam_mart_store/helper/route_helper.dart';
import 'package:sixam_mart_store/util/dimensions.dart';
import 'package:sixam_mart_store/util/images.dart';
import 'package:sixam_mart_store/util/styles.dart';

class AdSlideWidget extends StatelessWidget {
  final String title;
  final String subtitle;
  final String buttonText;
  final VoidCallback? onTap;

  const AdSlideWidget({
    super.key,
    required this.title,
    required this.subtitle,
    this.buttonText = 'create_ads',
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(
          horizontal: Dimensions.paddingSizeExtraSmall),
      child: Stack(
        children: [
          Container(
            height: 170,
            padding: const EdgeInsets.all(3),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(Dimensions.radiusLarge),
              color: Theme.of(context).cardColor,
              boxShadow: const [
                BoxShadow(
                  color: Colors.black12,
                  spreadRadius: 0,
                  blurRadius: 5,
                )
              ],
            ),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(Dimensions.radiusLarge),
                color: Theme.of(context).primaryColor.withValues(alpha: 0.1),
              ),
              padding: const EdgeInsets.all(Dimensions.paddingSizeDefault),
              child: Row(children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title.tr,
                        style: robotoBold.copyWith(
                          fontSize: Dimensions.fontSizeLarge,
                        ),
                      ),
                      const SizedBox(height: Dimensions.paddingSizeSmall),
                      Text(
                        subtitle.tr,
                        style: robotoRegular.copyWith(
                          fontSize: Dimensions.fontSizeDefault,
                          color: Theme.of(context)
                              .textTheme
                              .bodyLarge!
                              .color!
                              .withValues(alpha: 0.7),
                        ),
                      ),
                      const SizedBox(height: Dimensions.paddingSizeSmall),
                    ],
                  ),
                ),
                const SizedBox(width: 100), // Space for the main ad image
              ]),
            ),
          ),

          // Decorative shapes - moved to be slide-specific
          Positioned(
            top: 3,
            right: 3,
            child: const CustomAssetImageWidget(
              Images.adsRoundShape,
              height: 100,
              width: 100,
              color: Colors.white,
            ),
          ),

          Positioned(
            bottom: 3,
            right: 3,
            child: const CustomAssetImageWidget(
              Images.adsCurveShape,
              height: 100,
              width: 100,
              color: Colors.white,
            ),
          ),

          // Main Button
          PositionedDirectional(
            bottom: 15,
            start: 15,
            width: 120,
            child: CustomButtonWidget(
              buttonText: buttonText.tr,
              fontWeight: FontWeight.w500,
              fontSize: Dimensions.fontSizeDefault,
              onPressed: onTap ??
                  () => Get.toNamed(RouteHelper.getCreateAdvertisementRoute()),
            ),
          ),

          // Main Ad Image
          const PositionedDirectional(
            top: 30,
            end: 15,
            child: CustomAssetImageWidget(
              Images.adsImage,
              height: 85,
              width: 98,
            ),
          ),
        ],
      ),
    );
  }
}
