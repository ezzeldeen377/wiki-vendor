import 'package:sixam_mart_store/common/widgets/custom_app_bar_widget.dart';
import 'package:sixam_mart_store/features/auth/domain/models/module_permission_model.dart';
import 'package:sixam_mart_store/features/profile/controllers/profile_controller.dart';
import 'package:sixam_mart_store/features/splash/controllers/splash_controller.dart';
import 'package:sixam_mart_store/features/menu/domain/models/menu_model.dart';
import 'package:sixam_mart_store/helper/route_helper.dart';
import 'package:sixam_mart_store/util/dimensions.dart';
import 'package:sixam_mart_store/util/images.dart';
import 'package:sixam_mart_store/util/styles.dart';
import 'package:sixam_mart_store/features/menu/widgets/menu_list_item.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart_store/features/profile/domain/models/profile_model.dart';

class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Store? store = Get.find<ProfileController>().profileModel != null
        ? Get.find<ProfileController>().profileModel!.stores![0]
        : null;
    ModulePermissionModel? modulePermission =
        Get.find<ProfileController>().modulePermission;

    final List<MenuModel> accountList = [];
    final List<MenuModel> storeList = [];
    final List<MenuModel> reportList = [];
    final List<MenuModel> supportList = [];

    // Account Section
    accountList.add(MenuModel(
        icon: '',
        title: 'edit_profile'.tr,
        route: RouteHelper.getUpdateProfileRoute()));
    if (modulePermission!.businessPlan!) {
      accountList.add(MenuModel(
          icon: Images.mySubscriptionIcon,
          title: 'my_business_plan'.tr,
          route: RouteHelper.getMySubscriptionRoute()));
    }
    accountList.add(MenuModel(
        icon: Images.language,
        title: 'language'.tr,
        route: '',
        isLanguage: true));

    // Store Section
    if (modulePermission.item!) {
      storeList.add(MenuModel(
        icon: Images.addFood,
        title: 'all_items'.tr,
        route: RouteHelper.getAllItemsRoute(),
        isBlocked: !store!.itemSection!,
      ));
      storeList.add(MenuModel(
        icon: Images.pendingItemIcon,
        title: 'pending_item'.tr,
        route: RouteHelper.getPendingItemRoute(),
      ));
    }
    if (modulePermission.storeSetup!) {
      storeList.add(MenuModel(
          icon: Images.settingIcon,
          title: Get.find<SplashController>()
                  .configModel!
                  .moduleConfig!
                  .module!
                  .showRestaurantText!
              ? 'restaurant_config'.tr
              : 'store_config'.tr,
          route: RouteHelper.getStoreSettingsRoute(store!)));
    }
    if (modulePermission.category!) {
      storeList.add(MenuModel(
          icon: Images.categories,
          title: 'categories'.tr,
          route: RouteHelper.getCategoriesRoute()));
    }
    if (store?.module!.moduleType == 'food' && modulePermission.addon!) {
      storeList.add(MenuModel(
          icon: Images.addon,
          title: 'addons'.tr,
          route: RouteHelper.getAddonsRoute()));
    }
    if (modulePermission.coupon!) {
      storeList.add(MenuModel(
          icon: Images.coupon,
          title: 'coupon'.tr,
          route: RouteHelper.getCouponRoute()));
    }
    if (modulePermission.banner!) {
      storeList.add(MenuModel(
          icon: Images.bannerIcon,
          title: 'banner'.tr,
          route: RouteHelper.getBannerListRoute()));
    }
    if (modulePermission.advertisementList!) {
      storeList.add(MenuModel(
          icon: Images.adsMenu,
          title: 'advertisements'.tr,
          route: RouteHelper.getAdvertisementListRoute()));
    }
    if (modulePermission.campaign!) {
      storeList.add(MenuModel(
          icon: Images.campaign,
          title: 'campaign'.tr,
          route: RouteHelper.getCampaignRoute()));
    }
    if (modulePermission.deliveryman! || modulePermission.deliverymanList!) {
      if (store?.selfDeliverySystem == 1) {
        storeList.add(MenuModel(
            icon: Images.deliveryMan,
            title: 'delivery_man'.tr,
            route: RouteHelper.getDeliveryManRoute()));
      }
    }

    // Reports Section
    if (modulePermission.reviews!) {
      reportList.add(MenuModel(
        icon: Images.review,
        title: 'reviews'.tr,
        route: RouteHelper.getCustomerReviewRoute(),
      ));
    }
    if (modulePermission.chat!) {
      reportList.add(MenuModel(
        icon: Images.chat,
        title: 'conversation'.tr,
        route: RouteHelper.getConversationListRoute(),
      ));
    }
    if (modulePermission.expenseReport! || modulePermission.vatReport!) {
      reportList.add(MenuModel(
          icon: Images.expense,
          title: 'reports'.tr,
          route: RouteHelper.getReportsRoute()));
    }
    if (modulePermission.disbursementReport! ||
        modulePermission.walletMethod!) {
      if (Get.find<SplashController>().configModel!.disbursementType ==
          'automated') {
        reportList.add(MenuModel(
            icon: Images.disbursementIcon,
            title: 'disbursement'.tr,
            route: RouteHelper.getDisbursementMenuRoute()));
      }
    }

    // Support Section
    supportList.add(MenuModel(
        icon: Images.settingIcon,
        title: 'settings'.tr,
        route: RouteHelper.getSettingRoute()));
    supportList.add(MenuModel(
        icon: Images.policy,
        title: 'privacy_policy'.tr,
        route: RouteHelper.getPrivacyRoute()));
    supportList.add(MenuModel(
        icon: Images.terms,
        title: 'terms_condition'.tr,
        route: RouteHelper.getTermsRoute()));
    supportList
        .add(MenuModel(icon: Images.logOut, title: 'logout'.tr, route: ''));

    return Scaffold(
      appBar: CustomAppBarWidget(title: 'menu'.tr, isBackButtonExist: false),
      backgroundColor: Theme.of(context).cardColor.withOpacity(0.97),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(Dimensions.paddingSizeDefault),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          _SectionTitle(title: 'account'.tr),
          ListView.builder(
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemCount: accountList.length,
            itemBuilder: (context, index) => MenuListItem(
              menu: accountList[index],
              isProfile: index == 0,
              isLogout: false,
            ),
          ),
          const SizedBox(height: Dimensions.paddingSizeLarge),
          if (storeList.isNotEmpty) ...[
            _SectionTitle(title: 'store_management'.tr),
            ListView.builder(
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemCount: storeList.length,
              itemBuilder: (context, index) => MenuListItem(
                menu: storeList[index],
                isProfile: false,
                isLogout: false,
              ),
            ),
            const SizedBox(height: Dimensions.paddingSizeLarge),
          ],
          if (reportList.isNotEmpty) ...[
            _SectionTitle(title: 'reports_and_analytics'.tr),
            ListView.builder(
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemCount: reportList.length,
              itemBuilder: (context, index) => MenuListItem(
                menu: reportList[index],
                isProfile: false,
                isLogout: false,
              ),
            ),
            const SizedBox(height: Dimensions.paddingSizeLarge),
          ],
          _SectionTitle(title: 'others'.tr),
          ListView.builder(
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemCount: supportList.length,
            itemBuilder: (context, index) => MenuListItem(
              menu: supportList[index],
              isProfile: false,
              isLogout: index == supportList.length - 1,
            ),
          ),
        ]),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;
  const _SectionTitle({required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 8),
      child: Text(
        title.toUpperCase(),
        style: robotoBold.copyWith(
          fontSize: Dimensions.fontSizeExtraSmall,
          color: Theme.of(context).disabledColor,
          letterSpacing: 1.2,
        ),
      ),
    );
  }
}
