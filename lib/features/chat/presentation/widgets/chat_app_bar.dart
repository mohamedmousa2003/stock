// import 'package:flutter/material.dart';
// import 'package:easy_localization/easy_localization.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_svg/svg.dart';
// import 'package:stock_project/core/utils/app_colors.dart';
// import 'package:super_fitness/core/di/di.dart';
// import 'package:super_fitness/core/extensions/theme_context_extension.dart';
// import 'package:super_fitness/core/utils/assets_manager/assets_manager.dart';
// import 'package:super_fitness/features/edit_profile/presentation/view_model/profile_view_model.dart';
// import '../../../../config/di/di.dart';
// import '../../../../core/utils/app_text_style.dart';
// import '../../../edit_profile/presentation/view_model/profile_states.dart';
//
// class ChatAppBar extends StatelessWidget {
//   const ChatAppBar({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return ListTile(
//       contentPadding: EdgeInsets.zero,
//       trailing: GestureDetector(
//         onTap: () {
//           final scaffold = Scaffold.maybeOf(context);
//           if (scaffold != null) {
//             scaffold.openEndDrawer();
//           }
//         },
//         child: SvgPicture.asset(AssetsManager.drawerSvg),
//       ),
//       leading: GestureDetector(
//         onTap: () {
//           Navigator.pop(context);
//         },
//         child: CircleAvatar(
//           backgroundColor: AppColors.primaryColor,
//           child: SvgPicture.asset(AssetsManager.arrowBackSvg),
//         ),
//       ),
//       title: BlocBuilder<ProfileViewModel, ProfileStates>(
//         bloc: getIt.get<ProfileViewModel>(),
//         builder: (context, state) {
//           final user = state.userData?.data;
//           if (user != null) {
//             final firstName=user.firstName;
//             return Text(
//             "${"${"chat.hi"} "}$firstName",
//               textAlign: TextAlign.center,
//               style: AppTextStyles.medium16,
//             );
//           }
//           return Text(
//             'chat.hi',
//             textAlign: TextAlign.center,
//             style: AppTextStyles.medium16,
//           );
//         },
//       ),
//       subtitle: Text(
//         'chat.smartCoachSubtitle',
//         textAlign: TextAlign.center,
//         style: AppTextStyles.regular24.copyWith(fontWeight: FontWeight.bold),
//       ),
//     );
//   }
// }
