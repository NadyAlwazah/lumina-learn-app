import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lumina/core/constants/app_gap.dart';
import 'package:lumina/core/constants/app_padding.dart';
import 'package:lumina/core/constants/app_strings.dart';
import 'package:lumina/core/constants/styles.dart';
import 'package:lumina/core/widgets/custom_app_bar.dart';
import 'package:lumina/view/profile/profile_controller/profile_controller.dart';
import 'package:lumina/view/profile/profile_widgets/profile_info_container.dart';
import 'package:lumina/view/profile/profile_widgets/profile_options.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    final ProfileController controller = Get.find<ProfileController>();
    return Scaffold(
      appBar:CustomAppBar(leadingPaddingLeft:AppPadding.defaultPaddingScreen.left,
      title:AppStrings.profile,
      titleStyle:Styles.textStylePlayfair(fontStyle: FontStyle.normal,) ,onBackPressed: () {},),
      body:Padding(padding:AppPadding.defaultPaddingScreen,
      child: SingleChildScrollView(
        child:Column(
          children: [
        ProfileInfoContainer(controller: controller,isProfile: true,),
        AppGap.h20,
        const ProfileOptions(),
        AppGap.h32

          ],
        ),),),
    );
  }
}



