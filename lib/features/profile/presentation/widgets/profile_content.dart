import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:stock_project/features/profile/presentation/widgets/profile_form.dart';
import 'package:stock_project/features/profile/presentation/widgets/update_profile_button.dart';

import '../../../../config/cache/secure_cache/cache_keys.dart';
import '../../../../config/cache/secure_cache/secure_cache_helper.dart';
import '../../../../config/route_manager/routes.dart';
import '../../../../core/custom_widget/custom_button.dart';
import '../../../../core/helpers/my_responsive.dart';
import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/app_string.dart';
import '../../../auth/domain/entities/user_entity.dart';
import '../manager/profile_controller.dart';
import '../manager/update_profile/update_profile_cubit.dart';
import '../manager/update_profile/update_profile_event.dart';
import 'logout_dialog.dart';

class ProfileContent extends StatefulWidget {
  final ProfileController controller;
  final GlobalKey<FormState> formKey;
  final UserEntity user;

  const ProfileContent({
    super.key,
    required this.controller,
    required this.formKey,
    required this.user,
  });

  @override
  State<ProfileContent> createState() => ProfileContentState();
}

class ProfileContentState extends State<ProfileContent> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!widget.controller.isInitialized) {
        widget.controller.initializeFromUser(widget.user);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final controller = widget.controller;

    return SafeArea(
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        child: Padding(
          padding: MyResponsive.paddingAll(value: 16),
          child: Column(
            children: [
              SizedBox(height: MyResponsive.height(value: 40)),

              BlocBuilder<UpdateProfileCubit, UpdateProfileState>(
                builder: (context, state) {
                  final isLoading = state is UpdateProfileLoading;

                  return Column(
                    children: [
                      ProfileForm(
                        formKey: widget.formKey,
                        usernameController: controller.username,
                        firstNameController: controller.firstName,
                        lastNameController: controller.lastName,
                        emailController: controller.email,
                        phoneController: controller.phone,
                        isLoading: isLoading,
                      ),

                      SizedBox(height: MyResponsive.height(value: 34)),
                      UpdateProfileButton(
                        canSubmit: controller.hasChanges,
                        isLoading: isLoading,
                        onPressed: () {
                          FocusScope.of(context).unfocus();

                          context.read<UpdateProfileCubit>().doEvents(
                            UpdateProfile(
                              username: controller.username.text,
                              firstname: controller.firstName.text,
                              lastname: controller.lastName.text,
                              email: controller.email.text,
                              phone: controller.phone.text,
                            ),
                          );
                        },
                      ),
                      SizedBox(height: MyResponsive.height(value: 16)),
                      CustomButton(
                        title: AppStrings.logOut,
                        backgroundColor: AppColors.baseWhite,
                        foregroundColor: isLoading
                            ? AppColors.baseWhite
                            : AppColors.primaryColor,
                        onPressed: isLoading
                            ? null
                            : () {
                                showDialog(
                                  context: context,
                                  builder: (context) => LogoutDialog(
                                    onLogout: () {
                                      SecureCacheHelper.removeData(
                                        key: CacheKeys.token,
                                      );
                                      SecureCacheHelper.removeData(
                                        key: CacheKeys.rememberMe,
                                      );
                                      Navigator.pushNamedAndRemoveUntil(
                                        context,
                                        Routes.loginRoute,
                                        (route) => false,
                                      );
                                    },
                                  ),
                                );
                              },
                      ),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
