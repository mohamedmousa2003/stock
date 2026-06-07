// import 'package:flutter/material.dart';
//
// class ChatAiView extends StatelessWidget {
//   const ChatAiView({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return
//        SafeArea(
//         child: Padding(
//           padding: const EdgeInsets.all(8.0),
//           child: Column(
//             children: [
//               // ChatAppBar(),
//               Expanded(child: _GetStartView()),
//             ],
//           ),
//     );
//   }
// }
//
// class _GetStartView extends StatelessWidget {
//   const _GetStartView();
//
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         Expanded(child: Image.asset(AssetsManager.robot)),
//        Column(
//             children: [
//               Padding(
//                 padding: const EdgeInsets.all(8.0),
//                 child: Text(
//                   'chat.introTitle'.tr(),
//                   maxLines: 2,
//                   textAlign: TextAlign.center,
//                   style: theme.semiBold24.copyWith(fontWeight: FontWeight.w900),
//                 ),
//               ),
//               ElevatedButton(
//                 onPressed: () {
//                   Navigator.pushNamed(context, AppRoutes.smartChatAi);
//                 },
//                 child: Text('chat.getStarted'.tr()),
//               ),
//             ],
//           ),
//         ),
//       ],
//     );
//   }
// }
