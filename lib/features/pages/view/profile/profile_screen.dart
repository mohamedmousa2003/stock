import 'dart:io';

import 'package:flutter/material.dart';
import 'package:stock_project/core/utils/app_string.dart';
import '../../../../config/cache/secure_cache/cache_keys.dart';
import '../../../../config/cache/secure_cache/secure_cache_helper.dart';
import '../../../../config/route_manager/routes.dart';
import '../../../../core/custom_widget/custom_button.dart';
import '../../../../core/custom_widget/custom_text_form_field.dart';
import '../../../../core/helpers/my_responsive.dart';
import '../../../../core/utils/app_colors.dart';

class ProfileScreen extends StatelessWidget {
   ProfileScreen({super.key});
  final TextEditingController? userNameController = TextEditingController(text: "Mohamed Mousa");
  final TextEditingController? lastNameController = TextEditingController(text: "Mousa");
  final TextEditingController? firstNameController = TextEditingController(text: "Mohamed");
  final TextEditingController? emailController = TextEditingController(text: "mousa1152003@gmail.com");
  final TextEditingController? passwordController = TextEditingController(text: "Mousa@123");
  final TextEditingController? phoneController = TextEditingController(text: "01285947399");
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(AppString.profile),
        automaticallyImplyLeading: false,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              ProfileAvatarWidget(),
              SizedBox(height: MyResponsive.height(value: 24)),
              CustomTextFormField(
                controller:userNameController,
                type: TextFieldType.userName,
              ),
              SizedBox(height: MyResponsive.height(value: 24)),
              Row(
                children: [
                  Expanded(
                    child: CustomTextFormField(
                      controller:firstNameController,
                      type: TextFieldType.name,
                    ),),
                  SizedBox(width: MyResponsive.width(value: 5)),
                    Expanded(
                      child: CustomTextFormField(
                        controller:lastNameController,
                        type: TextFieldType.name,
                      ),)
                ],
              ),
              SizedBox(height: MyResponsive.height(value: 24)),
              CustomTextFormField(
                controller:emailController,
                type: TextFieldType.email,
              ),
              SizedBox(height: MyResponsive.height(value: 24)),
              CustomTextFormField(
                controller:passwordController,
                type: TextFieldType.password,
              ),
              SizedBox(height: MyResponsive.height(value: 24)),
              CustomTextFormField(
                controller:phoneController,
                type: TextFieldType.phone,
              ),
              SizedBox(height: MyResponsive.height(value: 40)),
              CustomButton(
                title: AppString.update,
                foregroundColor: AppColors.baseWhite,
                backgroundColor: AppColors.primaryColor,
                onPressed: () {},
              ),
              SizedBox(height: MyResponsive.height(value: 8)),
              CustomButton(
                title: AppString.logout,
                foregroundColor: AppColors.baseWhite,
                backgroundColor: AppColors.error,
                onPressed: () async {
                  await SecureCacheHelper.removeData(key: CacheKeys.token);
                  Navigator.pushReplacementNamed(context, Routes.loginRoute);
                },
              )
            ],
          ),
        ),
      )
    );
  }
}


/// ProfileAvatarWidget
///
/// Usage examples:
///
/// // Network image
/// ProfileAvatarWidget(imageUrl: 'https://...')
///
/// // Local file (after image picker)
/// ProfileAvatarWidget(imageFile: file)
///
/// // Initials fallback (no image)
/// ProfileAvatarWidget(initials: 'AK')
///
/// // With camera tap callback
/// ProfileAvatarWidget(
///   imageUrl: user.photo,
///   onCameraTap: () => pickImage(),
/// )

class ProfileAvatarWidget extends StatelessWidget {
  /// Network image URL
  final String? imageUrl;

  /// Local file (from image picker)
  final File? imageFile;

  /// Fallback initials when no image
  final String? initials;

  /// Called when camera icon is tapped
  final VoidCallback? onCameraTap;

  /// Avatar circle size (default 110)
  final double size;

  const ProfileAvatarWidget({
    super.key,
    this.imageUrl,
    this.imageFile,
    this.initials,
    this.onCameraTap,
    this.size = 110,
  });

  // ── pick image to show ────────────────────────────────────────────────────
  ImageProvider? get _imageProvider {
    if (imageFile != null) return FileImage(imageFile!);
    if (imageUrl != null && imageUrl!.isNotEmpty) {
      return NetworkImage(imageUrl!);
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final double cameraSize  = size * 0.32;   // camera badge scales with avatar
    final double borderWidth = size * 0.04;

    return SizedBox(
      width:  size + cameraSize * 0.5,
      height: size + cameraSize * 0.5,
      child: Stack(
        clipBehavior: Clip.none,
        children: [

          // ── Avatar circle ─────────────────────────────────────────────
          Positioned(
            top: 0,
            left: 0,
            child: Container(
              width:  size,
              height: size,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFF1E232D),
                border: Border.all(
                  color: const Color(0xFF2A2F3D),
                  width: borderWidth,
                ),
                image: _imageProvider != null
                    ? DecorationImage(
                  image: _imageProvider!,
                  fit: BoxFit.cover,
                )
                    : null,
              ),
              child: _imageProvider == null
                  ? Center(child: _buildInitials())
                  : null,
            ),
          ),

          // ── Camera badge ──────────────────────────────────────────────
          Positioned(
            bottom: 0,
            right:  0,
            child: GestureDetector(
              onTap: onCameraTap,
              child: Container(
                width:  cameraSize,
                height: cameraSize,
                decoration: BoxDecoration(
                  color:  const Color(0xFF2A2F3D),
                  shape:  BoxShape.circle,
                  border: Border.all(
                    color: const Color(0xFF0A0C10),
                    width: borderWidth * 0.8,
                  ),
                ),
                child: Icon(
                  Icons.camera_alt_rounded,
                  color: const Color(0xFFF0F2F7),
                  size: cameraSize * 0.52,
                ),
              ),
            ),
          ),

        ],
      ),
    );
  }

  // ── Initials fallback ─────────────────────────────────────────────────────
  Widget _buildInitials() {
    final label = initials?.isNotEmpty == true
        ? initials!.substring(0, initials!.length.clamp(0, 2)).toUpperCase()
        : '?';

    return Text(
      label,
      style: TextStyle(
        fontSize:   size * 0.28,
        fontWeight: FontWeight.w700,
        color:      const Color(0xFFF0F2F7),
        letterSpacing: 1,
      ),
    );
  }
}