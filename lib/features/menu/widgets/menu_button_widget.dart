import 'package:sixam_mart_store/features/auth/controllers/auth_controller.dart';
import 'package:sixam_mart_store/features/language/controllers/language_controller.dart';
import 'package:sixam_mart_store/features/language/widgets/language_bottom_sheet_widget.dart';
import 'package:sixam_mart_store/features/profile/controllers/profile_controller.dart';
import 'package:sixam_mart_store/features/menu/domain/models/menu_model.dart';
import 'package:sixam_mart_store/features/subscription/controllers/subscription_controller.dart';
import 'package:sixam_mart_store/helper/route_helper.dart';
import 'package:sixam_mart_store/util/dimensions.dart';
import 'package:sixam_mart_store/util/images.dart';
import 'package:sixam_mart_store/util/styles.dart';
import 'package:sixam_mart_store/common/widgets/confirmation_dialog_widget.dart';
import 'package:sixam_mart_store/common/widgets/custom_image_widget.dart';
import 'package:sixam_mart_store/common/widgets/custom_snackbar_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MenuButtonWidget extends StatelessWidget {
  final MenuModel menu;
  final bool isProfile;
  final bool isLogout;
  const MenuButtonWidget(
      {super.key,
      required this.menu,
      required this.isProfile,
      required this.isLogout});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () async {
        if (menu.isBlocked) {
          showCustomSnackBar('this_feature_is_blocked_by_admin'.tr);
        } else if (menu.isNotSubscribe) {
          showCustomSnackBar('you_have_no_available_subscription'.tr);
        } else if (menu.isLanguage) {
          _manageLanguageFunctionality();
        } else {
          if (isLogout) {
            if (Get.find<AuthController>().isLoggedIn()) {
              Get.dialog(
                  ConfirmationDialogWidget(
                      icon: Images.support,
                      description: 'are_you_sure_to_logout'.tr,
                      isLogOut: true,
                      onYesPressed: () async {
                        Get.find<AuthController>().clearSharedData();
                        await Get.find<ProfileController>()
                            .trialWidgetShow(route: RouteHelper.payment);
                        Get.offAllNamed(RouteHelper.getSignInRoute());
                      }),
                  useSafeArea: false);
            } else {
              await Get.find<ProfileController>()
                  .trialWidgetShow(route: RouteHelper.payment);
              Get.find<AuthController>().clearSharedData();
              Get.toNamed(RouteHelper.getSignInRoute());
            }
          } else {
            if (menu.route == RouteHelper.mySubscription) {
              Get.offNamed(menu.route);
            } else if (menu.route.isNotEmpty) {
              if (!Get.find<SubscriptionController>().isTrialEndModalShown) {
                Get.find<SubscriptionController>()
                    .trialEndBottomSheet()
                    .then((trialEnd) {
                  if (trialEnd) {
                    Get.toNamed(menu.route);
                  } else {
                    Get.find<SubscriptionController>()
                        .setTrialEndModalShown(true);
                  }
                });
              } else {
                Get.toNamed(menu.route);
              }
            }
          }
        }
      },
      child: Container(
        padding: const EdgeInsets.all(Dimensions.paddingSizeExtraSmall),
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
          border: Border.all(color: Colors.grey[100]!, width: 1),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              height: 50,
              width: 50,
              padding: const EdgeInsets.all(Dimensions.paddingSizeSmall),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
                color: isLogout
                    ? Get.find<AuthController>().isLoggedIn()
                        ? Colors.red.withOpacity(0.1)
                        : Colors.green.withOpacity(0.1)
                    : Theme.of(context).primaryColor.withOpacity(0.1),
              ),
              alignment: Alignment.center,
              child: isProfile
                  ? const ProfileImageWidget(size: 40)
                  : Image.asset(
                      menu.icon,
                      width: 30,
                      height: 30,
                      color: isLogout
                          ? Get.find<AuthController>().isLoggedIn()
                              ? Colors.red
                              : Colors.green
                          : Theme.of(context).primaryColor,
                    ),
            ),
            const SizedBox(height: Dimensions.paddingSizeSmall),
            Text(
              menu.title,
              style: robotoMedium.copyWith(
                  fontSize: Dimensions.fontSizeExtraSmall),
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }

  void _manageLanguageFunctionality() {
    Get.find<LocalizationController>().saveCacheLanguage(null);
    Get.find<LocalizationController>().searchSelectedLanguage();

    showModalBottomSheet(
      isScrollControlled: true,
      useRootNavigator: true,
      context: Get.context!,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
            topLeft: Radius.circular(Dimensions.radiusExtraLarge),
            topRight: Radius.circular(Dimensions.radiusExtraLarge)),
      ),
      builder: (context) {
        return ConstrainedBox(
          constraints: BoxConstraints(
              maxHeight: MediaQuery.of(context).size.height * 0.8),
          child: const LanguageBottomSheetWidget(),
        );
      },
    ).then((value) => Get.find<LocalizationController>().setLanguage(
        Get.find<LocalizationController>().getCacheLocaleFromSharedPref()));
  }
}

class ProfileImageWidget extends StatelessWidget {
  final double size;
  const ProfileImageWidget({super.key, required this.size});

  @override
  Widget build(BuildContext context) {
    bool isOwner = Get.find<AuthController>().getUserType() == 'owner';

    return GetBuilder<ProfileController>(builder: (profileController) {
      return Container(
        decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(width: 2, color: Colors.white)),
        child: ClipOval(
          child: CustomImageWidget(
            image: isOwner
                ? profileController.profileModel?.imageFullUrl ?? ''
                : profileController.profileModel?.employeeInfo?.imageFullUrl ??
                    '',
            width: size,
            height: size,
            fit: BoxFit.cover,
          ),
        ),
      );
    });
  }
}
