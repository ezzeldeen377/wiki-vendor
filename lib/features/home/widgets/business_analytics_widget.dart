import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart_store/common/widgets/custom_popup_menu_button.dart';
import 'package:sixam_mart_store/features/profile/controllers/profile_controller.dart';
import 'package:sixam_mart_store/helper/price_converter_helper.dart';
import 'package:sixam_mart_store/util/dimensions.dart';
import 'package:sixam_mart_store/util/images.dart';
import 'package:sixam_mart_store/util/styles.dart';

class BusinessAnalyticsWidget extends StatefulWidget {
  final ProfileController profileController;
  const BusinessAnalyticsWidget({super.key, required this.profileController});

  @override
  State<BusinessAnalyticsWidget> createState() =>
      _BusinessAnalyticsWidgetState();
}

class _BusinessAnalyticsWidgetState extends State<BusinessAnalyticsWidget> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final List<MenuItem> items = [
      MenuItem('all'.tr, null, 0, Colors.blue),
      MenuItem('today'.tr, null, 1, Colors.blue),
      MenuItem('this_week'.tr, null, 2, Colors.indigoAccent),
      MenuItem('this_month'.tr, null, 3, Colors.orange),
    ];

    double totalEarning = 0.0;
    int totalOrders = 0;

    if (widget.profileController.profileModel != null) {
      switch (_selectedIndex) {
        case 0:
          totalEarning =
              widget.profileController.profileModel!.totalEarning ?? 0;
          totalOrders = widget.profileController.profileModel!.orderCount ?? 0;
          break;
        case 1:
          totalEarning =
              widget.profileController.profileModel!.todaysEarning ?? 0;
          totalOrders =
              widget.profileController.profileModel!.todaysOrderCount ?? 0;
          break;
        case 2:
          totalEarning =
              widget.profileController.profileModel!.thisWeekEarning ?? 0;
          totalOrders =
              widget.profileController.profileModel!.thisWeekOrderCount ?? 0;
          break;
        case 3:
          totalEarning =
              widget.profileController.profileModel!.thisMonthEarning ?? 0;
          totalOrders =
              widget.profileController.profileModel!.thisMonthOrderCount ?? 0;
          break;
      }
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'business_analytics'.tr,
              style: robotoBold.copyWith(
                fontSize: Dimensions.fontSizeLarge,
                color: Colors.black87,
              ),
            ),
            _TimeRangeSelector(
              items: items,
              selectedIndex: _selectedIndex,
              onSelected: (int value) {
                setState(() {
                  _selectedIndex = value;
                });
              },
            ),
          ],
        ),
        const SizedBox(height: Dimensions.paddingSizeLarge),
        Row(
          children: [
            Expanded(
              child: _AnalyticsCard(
                title: 'total_earning'.tr,
                value: PriceConverterHelper.convertPrice(totalEarning),
                icon: Images.walletBold,
                gradientColor: Theme.of(context).primaryColor,
              ),
            ),
            const SizedBox(width: Dimensions.paddingSizeDefault),
            Expanded(
              child: _AnalyticsCard(
                title: 'total_orders'.tr,
                value: '$totalOrders',
                icon: Images.shapeImage,
                gradientColor: const Color(0xFFFF9433),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _AnalyticsCard extends StatelessWidget {
  final String title;
  final String value;
  final String icon;
  final Color gradientColor;

  const _AnalyticsCard({
    required this.title,
    required this.value,
    required this.icon,
    required this.gradientColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 110,
      padding: const EdgeInsets.all(Dimensions.paddingSizeDefault),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(Dimensions.radiusLarge),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            gradientColor.withOpacity(0.8),
            gradientColor,
          ],
        ),
        boxShadow: [
          BoxShadow(
            color: gradientColor.withOpacity(0.35),
            offset: const Offset(0, 5),
            blurRadius: 15,
            spreadRadius: 1,
          ),
        ],
      ),
      child: Stack(
        children: [
          PositionedDirectional(
            end: -10,
            bottom: -10,
            child: Opacity(
              opacity: 0.1,
              child:
                  Image.asset(icon, height: 80, width: 80, color: Colors.white),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.all(Dimensions.paddingSizeExtraSmall),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
                ),
                child: Image.asset(icon,
                    height: 20, width: 20, color: Colors.white),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: robotoMedium.copyWith(
                      fontSize: Dimensions.fontSizeSmall,
                      color: Colors.white.withOpacity(0.9),
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    value,
                    style: robotoBold.copyWith(
                      fontSize: Dimensions.fontSizeExtraLarge,
                      color: Colors.white,
                    ),
                    textDirection: TextDirection.ltr,
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _TimeRangeSelector extends StatelessWidget {
  final List<MenuItem> items;
  final int selectedIndex;
  final Function(int) onSelected;

  const _TimeRangeSelector({
    required this.items,
    required this.selectedIndex,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return CustomPopupMenuButton(
      items: items,
      onSelected: (int value) => onSelected(value),
      child: Container(
        height: 35,
        padding: const EdgeInsets.symmetric(
          horizontal: Dimensions.paddingSizeSmall,
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
          border: Border.all(width: 1),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.03),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Text(
              items[selectedIndex].title,
              style: robotoMedium.copyWith(
                fontSize: Dimensions.fontSizeSmall,
              ),
            ),
            const SizedBox(width: 4),
            const Icon(
              Icons.keyboard_arrow_down_rounded,
              size: 18,
            ),
          ],
        ),
      ),
    );
  }
}
