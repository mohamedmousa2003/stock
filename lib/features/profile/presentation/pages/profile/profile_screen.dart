import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../config/user/manager/user_cubit.dart';
import '../../../../../config/user/manager/user_events.dart';
import '../../../../../config/user/manager/user_state.dart';
import '../../../../../core/custom_widget/custom_error_widget.dart';
import '../../../../../core/custom_widget/custom_loading_indicator.dart';
import '../../../../../core/helpers/app_snackbar.dart';
import '../../../../../core/utils/app_string.dart';
import '../../manager/profile_controller.dart';
import '../../manager/update_profile/update_profile_cubit.dart';
import '../../widgets/cancel_edits_dialog.dart';
import '../../widgets/profile_content.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final controller = ProfileController();
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    _addListeners();
  }

  void _addListeners() {
    controller.username.addListener(_onChange);
    controller.firstName.addListener(_onChange);
    controller.lastName.addListener(_onChange);
    controller.email.addListener(_onChange);
    controller.phone.addListener(_onChange);
  }

  void _onChange() {
    if (!mounted || !controller.isInitialized) return;

    setState(() {
      controller.updateChangeStatus();
    });
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  Future<void> _handleDiscardChanges() async {
    FocusManager.instance.primaryFocus?.unfocus();

    final shouldDiscard = await showDialog<bool>(
      context: context,
      builder: (context) => CancelEditsDialog(),
    );

    if (shouldDiscard == true) {
      final user = context.read<UserCubit>().state.user;

      if (user != null) {
        Future.microtask(() {
          controller.initializeFromUser(user, force: true);
          setState(() {});
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<UpdateProfileCubit, UpdateProfileState>(
      listener: (context, state) {
        if (state is UpdateProfileError) {
          AppSnackbar.error(context, state.errorMessage);
        }

        if (state is UpdateProfileSuccess) {
          controller.initializeFromUser(state.updateProfile);

          context.read<UserCubit>().doEvent(
            SetUserDataEvent(user: state.updateProfile),
          );
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            controller.hasChanges ? AppStrings.editProfile : AppStrings.profile,
          ),
          automaticallyImplyLeading: controller.hasChanges,
          leading: controller.hasChanges
              ? IconButton(
                  icon: const Icon(Icons.arrow_back_ios_new),
                  onPressed: _handleDiscardChanges,
                )
              : null,
        ),

        body: WillPopScope(
          onWillPop: () async {
            if (!controller.hasChanges) return true;

            await _handleDiscardChanges();
            return false;
          },
          child: RefreshIndicator(
            onRefresh: () async {
              final user = context.read<UserCubit>().state.user;

              if (user != null) {
                controller.initializeFromUser(user, force: true);
                setState(() {});
              }
            },
            child: BlocBuilder<UserCubit, UserState>(
              builder: (context, state) {
                if (state.isLoading) {
                  return const CustomLoadingIndicator();
                }

                if (state.user == null) {
                  return CustomErrorWidget(errorMessage: AppStrings.noUserData);
                }

                return ProfileContent(
                  controller: controller,
                  formKey: _formKey,
                  user: state.user!,
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
