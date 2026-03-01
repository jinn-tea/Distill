import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:distill/constants/app_colors.dart';
import 'package:distill/core/locale/cubit/locale_cubit.dart';
import 'package:distill/go_router/exports.dart';
import 'package:distill/l10n/gen/app_localizations.dart';
import 'package:toastification/toastification.dart';

class AppView extends StatelessWidget {
  const AppView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LocaleCubit, LocaleState>(
      builder: (context, state) {
        return ToastificationWrapper(
          child: AnnotatedRegion<SystemUiOverlayStyle>(
            value: const SystemUiOverlayStyle(
              statusBarColor: Colors.transparent,
              statusBarIconBrightness: Brightness.dark,
              statusBarBrightness: Brightness.light,
            ),
            child: MaterialApp.router(
              routerConfig: AppRouter.router,
              theme: ThemeData(
                appBarTheme: const AppBarTheme(
                  systemOverlayStyle: SystemUiOverlayStyle.light,
                  backgroundColor: Colors.transparent,
                  elevation: 0,
                ),
                scaffoldBackgroundColor: AppColors.backgroundPrimary,
                useMaterial3: true,
                textSelectionTheme: TextSelectionThemeData(
                  cursorColor: AppColors.blackPrimary,
                  selectionColor:
                      AppColors.blackPrimary.withValues(alpha: 0.25),
                  selectionHandleColor: AppColors.blackPrimary,
                ),
              ),
              locale: DevicePreview.locale(context) ?? state.locale,
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              debugShowCheckedModeBanner: false,
              builder: DevicePreview.appBuilder,
            ),
          ),
        );
      },
    );
  }
}
