import 'package:sixam_mart_store/common/widgets/custom_image_widget.dart';
import 'package:sixam_mart_store/features/store/domain/models/review_model.dart';
import 'package:sixam_mart_store/helper/date_converter_helper.dart';
import 'package:sixam_mart_store/util/dimensions.dart';
import 'package:sixam_mart_store/util/styles.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ReviewWidget extends StatelessWidget {
  final ReviewModel review;
  final bool hasDivider;
  final bool fromStore;
  final double? width;
  const ReviewWidget(
      {super.key,
      required this.review,
      required this.hasDivider,
      required this.fromStore,
      this.width});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width ?? (fromStore ? context.width * 0.8 : null),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          ClipOval(
            child: CustomImageWidget(
              image: fromStore
                  ? '${review.itemImageFullUrl}'
                  : '${review.customer?.imageFullUrl}',
              height: 40,
              width: 40,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: Dimensions.paddingSizeSmall),
          Expanded(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                Text(
                  fromStore
                      ? review.itemName!
                      : (review.customer != null
                          ? '${review.customer!.fName} ${review.customer!.lName}'
                          : review.customerName ?? 'customer_not_found'.tr),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style:
                      robotoBold.copyWith(fontSize: Dimensions.fontSizeSmall),
                ),
                const SizedBox(height: 2),
                Text(
                  DateConverterHelper.convertDateToDate(review.createdAt!),
                  style: robotoRegular.copyWith(
                      color: Theme.of(context).disabledColor,
                      fontSize: Dimensions.fontSizeExtraSmall),
                ),
              ])),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.orange.withOpacity(0.1),
              borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
            ),
            child: Row(children: [
              const Icon(Icons.star_rounded, color: Colors.orange, size: 14),
              const SizedBox(width: 2),
              Text(
                review.rating!.toString(),
                style: robotoBold.copyWith(
                    fontSize: Dimensions.fontSizeExtraSmall,
                    color: Colors.orange),
              ),
            ]),
          ),
        ]),
        const SizedBox(height: Dimensions.paddingSizeSmall),
        if (review.comment != null && review.comment!.isNotEmpty)
          Text(
            review.comment!,
            maxLines: fromStore ? 2 : 10,
            overflow: TextOverflow.ellipsis,
            style: robotoRegular.copyWith(
              color: Theme.of(context)
                  .textTheme
                  .bodyLarge
                  ?.color
                  ?.withOpacity(0.8),
              fontSize: Dimensions.fontSizeSmall,
              height: 1.4,
            ),
          ),
      ]),
    );
  }
}
