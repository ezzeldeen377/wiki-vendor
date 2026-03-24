import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart_store/common/widgets/custom_image_widget.dart';
import 'package:sixam_mart_store/features/profile/domain/models/profile_model.dart';
import 'package:sixam_mart_store/helper/price_converter_helper.dart';
import 'package:sixam_mart_store/helper/route_helper.dart';
import 'package:sixam_mart_store/util/dimensions.dart';
import 'package:sixam_mart_store/util/images.dart';
import 'package:sixam_mart_store/util/styles.dart';

class StoreHeaderInfo extends StatelessWidget {
  final Store store;
  const StoreHeaderInfo({super.key, required this.store});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 1170,
      padding: const EdgeInsets.all(Dimensions.paddingSizeDefault),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: const BorderRadius.vertical(
            bottom: Radius.circular(Dimensions.radiusLarge)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            offset: const Offset(0, 5),
            blurRadius: 10,
          )
        ],
      ),
      child: Column(children: [
        Row(children: [
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
              border: Border.all(
                  color: Theme.of(context).primaryColor.withOpacity(0.1),
                  width: 1),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
              child: CustomImageWidget(
                image: '${store.logoFullUrl}',
                height: 80,
                width: 80,
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(width: Dimensions.paddingSizeDefault),
          Expanded(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                Text(
                  store.name ?? '',
                  style: robotoBold.copyWith(
                      fontSize: Dimensions.fontSizeExtraLarge),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Row(children: [
                  Icon(Icons.location_on_outlined,
                      size: 14, color: Theme.of(context).disabledColor),
                  const SizedBox(width: 4),
                  Expanded(
                      child: Text(
                    store.address ?? '',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: robotoRegular.copyWith(
                        fontSize: Dimensions.fontSizeSmall,
                        color: Theme.of(context).disabledColor),
                  )),
                ]),
                const SizedBox(height: 8),
                Row(children: [
                  _RatingBadge(rating: store.avgRating ?? 0),
                  const SizedBox(width: Dimensions.paddingSizeSmall),
                  Text(
                    '${store.ratingCount ?? 0} ${'ratings'.tr}',
                    style: robotoRegular.copyWith(
                        fontSize: Dimensions.fontSizeExtraSmall,
                        color: Theme.of(context).disabledColor),
                  ),
                ]),
              ])),
          _AnnouncementButton(store: store),
        ]),
        if (store.discount != null) ...[
          const SizedBox(height: Dimensions.paddingSizeDefault),
          _DiscountBanner(store: store),
        ],
        if (store.delivery! && store.freeDelivery!) ...[
          const SizedBox(height: Dimensions.paddingSizeSmall),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            decoration: BoxDecoration(
              color: Theme.of(context).primaryColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
            ),
            child: Text(
              'free_delivery'.tr,
              style: robotoMedium.copyWith(
                  fontSize: Dimensions.fontSizeExtraSmall,
                  color: Theme.of(context).primaryColor),
            ),
          ),
        ],
      ]),
    );
  }
}

class _RatingBadge extends StatelessWidget {
  final double rating;
  const _RatingBadge({required this.rating});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: Colors.orange.withOpacity(0.1),
        borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
      ),
      child: Row(children: [
        Icon(Icons.star_rounded, color: Colors.orange, size: 16),
        const SizedBox(width: 2),
        Text(
          rating.toStringAsFixed(1),
          style: robotoBold.copyWith(
              fontSize: Dimensions.fontSizeSmall, color: Colors.orange),
        ),
      ]),
    );
  }
}

class _AnnouncementButton extends StatelessWidget {
  final Store store;
  const _AnnouncementButton({required this.store});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => Get.toNamed(RouteHelper.getAnnouncementRoute(
        announcementStatus: store.isAnnouncementActive!,
        announcementMessage: store.announcementMessage ?? '',
      )),
      child: Container(
        padding: const EdgeInsets.all(Dimensions.paddingSizeSmall),
        decoration: BoxDecoration(
          color: Theme.of(context).primaryColor.withOpacity(0.1),
          shape: BoxShape.circle,
        ),
        child: Image.asset(Images.announcementIcon,
            height: 20, width: 20, color: Theme.of(context).primaryColor),
      ),
    );
  }
}

class _DiscountBanner extends StatelessWidget {
  final Store store;
  const _DiscountBanner({required this.store});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
        gradient: LinearGradient(
          colors: [
            Theme.of(context).primaryColor,
            Theme.of(context).primaryColor.withOpacity(0.8)
          ],
        ),
      ),
      padding: const EdgeInsets.all(Dimensions.paddingSizeSmall),
      child: Text(
        '${store.discount!.discountType == 'percent' ? '${store.discount!.discount}%' : PriceConverterHelper.convertPrice(store.discount!.discount)} '
        '${'discount_will_be_applicable_when_order_amount_exceeds_is_more_than'.tr} ${PriceConverterHelper.convertPrice(store.discount!.minPurchase)},'
        ' ${'max'.tr}: ${PriceConverterHelper.convertPrice(store.discount!.maxDiscount)} ${'discount_is_applicable'.tr}',
        style: robotoMedium.copyWith(
            fontSize: Dimensions.fontSizeSmall, color: Colors.white),
        textAlign: TextAlign.center,
        maxLines: 3,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }
}
