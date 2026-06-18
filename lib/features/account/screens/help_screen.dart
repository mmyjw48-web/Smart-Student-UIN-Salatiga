// // lib/features/account/screens/help_screen.dart
// import 'package:flutter/material.dart';
// import '../../../core/constants/app_colors.dart';
// import '../../../core/constants/app_icons.dart';
// import '../../../core/constants/app_sizes.dart';
// import '../../../core/constants/app_strings.dart';
// import '../../../core/widgets/custom_button.dart';

// class HelpScreen extends StatelessWidget {
//   const HelpScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.white,
//       appBar: AppBar(
//         backgroundColor: AppColors.white,
//         elevation: 0,
//         leading: IconButton(
//           icon: const Icon(AppIcons.close, color: AppColors.textPrimary),
//           onPressed: () => Navigator.pop(context),
//         ),
//         title: const Text(
//           AppStrings.bantuan,
//           style: TextStyle(
//             color: AppColors.textPrimary,
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//         actions: [
//           IconButton(
//             icon: const Icon(AppIcons.refresh, color: AppColors.textPrimary),
//             onPressed: () {},
//           ),
//         ],
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(AppSizes.paddingMD),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             const SizedBox(height: 40),
//             const Text(
//               'smart.uinsalatiga.ac.id',
//               style: TextStyle(
//                 fontSize: 28,
//                 fontWeight: FontWeight.bold,
//                 color: AppColors.textPrimary,
//               ),
//             ),
//             const SizedBox(height: 8),
//             const Text(
//               'Melakukan verifikasi keamanan',
//               style: TextStyle(
//                 fontSize: AppSizes.fontXL,
//                 fontWeight: FontWeight.bold,
//                 color: AppColors.textPrimary,
//               ),
//             ),
//             const SizedBox(height: 12),
//             const Text(
//               'Situs web menggunakan layanan keamanan untuk melindungi dari bot jahat. Halaman ini ditunjukkan semasa kami memverifikasi bahwa Anda bukan bot.',
//               style: TextStyle(
//                 fontSize: AppSizes.fontMD,
//                 color: AppColors.textSecondary,
//                 height: 1.5,
//               ),
//             ),
//             const SizedBox(height: 40),
//             const Text(
//               'Hai Umi,',
//               style: TextStyle(
//                 fontWeight: FontWeight.bold,
//                 color: AppColors.primary,
//                 fontSize: AppSizes.fontLG,
//               ),
//             ),
//             const SizedBox(height: 4),
//             const Text(
//               'Kami Siap Membantu, pilih layanan sesuai dengan masalahmu..',
//               style: TextStyle(
//                 fontSize: AppSizes.fontSM,
//                 color: AppColors.textSecondary,
//               ),
//             ),
//             const SizedBox(height: 16),
//             Container(
//               padding: const EdgeInsets.all(AppSizes.paddingMD),
//               decoration: BoxDecoration(
//                 color: AppColors.white,
//                 borderRadius: BorderRadius.circular(AppSizes.radiusMD),
//                 boxShadow: [
//                   BoxShadow(
//                     color: Colors.black.withOpacity(0.06),
//                     blurRadius: 8,
//                   ),
//                 ],
//               ),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Row(
//                     children: [
//                       const CircleAvatar(
//                         radius: 20,
//                         backgroundColor: AppColors.softGray,
//                         child: Icon(AppIcons.profile,
//                             size: 24, color: AppColors.textSecondary),
//                       ),
//                       const SizedBox(width: 10),
//                       const Expanded(
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Text(
//                               'Maulana Ayub',
//                               style: TextStyle(fontWeight: FontWeight.bold),
//                             ),
//                             Text(
//                               'Teknologi Informasi & Pangkalan Data',
//                               style: TextStyle(
//                                   fontSize: AppSizes.fontSM,
//                                   color: AppColors.textSecondary),
//                             ),
//                           ],
//                         ),
//                       ),
//                       Container(
//                         padding: const EdgeInsets.symmetric(
//                             horizontal: 10, vertical: 4),
//                         decoration: BoxDecoration(
//                           color: AppColors.statusOrange.withOpacity(0.15),
//                           borderRadius:
//                               BorderRadius.circular(AppSizes.radiusRound),
//                         ),
//                         child: const Text(
//                           'Pelayanan Tutup',
//                           style: TextStyle(
//                             color: AppColors.statusOrange,
//                             fontSize: AppSizes.fontXS,
//                             fontWeight: FontWeight.w600,
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                   const SizedBox(height: 10),
//                   const Text(
//                     'Kendala Teknis Aplikasi (error bug)',
//                     style: TextStyle(fontWeight: FontWeight.bold),
//                   ),
//                   const Divider(),
//                   const Text(
//                     '* Mungkin pesan anda tidak segera dibalas karena ok jam kerja , Tinggalkan pesan dan kami akan membalas pada jam kerja.',
//                     style: TextStyle(
//                       color: AppColors.statusOrange,
//                       fontSize: AppSizes.fontXS,
//                       fontStyle: FontStyle.italic,
//                     ),
//                   ),
//                   const SizedBox(height: 12),
//                   Align(
//                     alignment: Alignment.centerRight,
//                     child: CustomButton(
//                       label: 'Chat Wa',
//                       icon: AppIcons.whatsapp,
//                       width: 120,
//                       height: 40,
//                       onTap: () {},
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// lib/features/account/screens/help_screen.dart
import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_icons.dart';
import '../../../core/constants/app_sizes.dart';
import '../../../core/constants/app_strings.dart';

class HelpScreen extends StatelessWidget {
  const HelpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Scaffold(
        backgroundColor: AppColors.white,
        appBar: AppBar(
          backgroundColor: AppColors.white,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(AppIcons.refresh, color: AppColors.textPrimary),
            onPressed: () {},
          ),
          title: const Text(
            AppStrings.bantuan,
            style: TextStyle(
              color: AppColors.textPrimary,
              fontWeight: FontWeight.bold,
            ),
          ),
          actions: [
            IconButton(
              icon: const Icon(AppIcons.close, color: AppColors.textPrimary),
              onPressed: () => Navigator.pop(context),
            ),
          ],
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSizes.paddingMD),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              const Text(
                'smart.uinsalatiga.ac.id',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Melakukan verifikasi keamanan',
                style: TextStyle(
                  fontSize: AppSizes.fontXL,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Situs web menggunakan layanan keamanan untuk melindungi dari bot jahat. Halaman ini ditunjukkan semasa kami memverifikasi bahwa Anda bukan bot.',
                style: TextStyle(
                  fontSize: AppSizes.fontMD,
                  color: AppColors.textSecondary,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 32),
              const Text(
                'Hai Umi,',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: AppColors.primary,
                  fontSize: AppSizes.fontLG,
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                'Kami Siap Membantu, pilih layanan sesuai dengan masalahmu..',
                style: TextStyle(
                  fontSize: AppSizes.fontSM,
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: 16),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(AppSizes.paddingMD),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(AppSizes.radiusMD),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.08),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: AppColors.statusOrange.withOpacity(0.15),
                            borderRadius:
                                BorderRadius.circular(AppSizes.radiusRound),
                          ),
                          child: const Text(
                            'Pelayanan Tutup',
                            style: TextStyle(
                              color: AppColors.statusOrange,
                              fontSize: AppSizes.fontXS,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Maulana Ayub',
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                              Text(
                                'Teknologi Informasi & Pangkalan Data',
                                style: TextStyle(
                                  fontSize: AppSizes.fontSM,
                                  color: AppColors.textSecondary,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const CircleAvatar(
                          radius: 18,
                          backgroundColor: AppColors.softGray,
                          child: Icon(AppIcons.profile,
                              size: 20, color: AppColors.textSecondary),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'Kendala Teknis Aplikasi (error bug)',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const Divider(),
                    const SizedBox(height: 10),
                    const Text(
                      '* Mungkin pesan anda tidak segera dibalas karena ok jam kerja, Tinggalkan pesan dan kami akan membalas pada jam kerja.',
                      style: TextStyle(
                        color: AppColors.statusOrange,
                        fontSize: AppSizes.fontXS,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Align(
                      alignment: Alignment.centerRight,
                      child: SizedBox(
                        width: 140,
                        height: 50,
                        child: ElevatedButton.icon(
                          onPressed: () {},
                          icon: const Icon(Icons.chat_outlined, size: 16),
                          label: const Text('Chat Wa'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primary,
                            foregroundColor: AppColors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
