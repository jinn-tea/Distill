import 'package:distill/exports.dart';

/// Universal round, fixed-size back button for app bars.
/// White circle with black arrow so it stands out from the background.
class CustomBackButton extends StatelessWidget {
  const CustomBackButton({
    super.key,
    this.onPressed,
  });

  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return CustomCircleButton(
      icon: SvgPicture.asset(
        AssetPaths.arrowLeftIcon,
        colorFilter: const ColorFilter.mode(
          AppColors.blackPrimary,
          BlendMode.srcIn,
        ),
      ),
      onPressed: onPressed ?? () => context.pop(),
      backgroundColor: AppColors.white,
    );
  }
}

/// Universal round, fixed-size circle button for app bar leading/actions.
/// Same size ([40]) everywhere for consistency.
class CustomCircleButton extends StatelessWidget {
  const CustomCircleButton({
    required this.icon,
    required this.onPressed,
    super.key,
    this.backgroundColor,
    this.foregroundColor,
  });

  final Widget icon;
  final VoidCallback onPressed;
  final Color? backgroundColor;
  final Color? foregroundColor;

  @override
  Widget build(BuildContext context) {
    const double size = 40;
    return SizedBox(
      width: size,
      height: size,
      child: IconButton(
        onPressed: onPressed,
        icon: icon,
        style: IconButton.styleFrom(
          minimumSize: Size(size, size),
          padding: EdgeInsets.zero,
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          shape: const CircleBorder(),
          backgroundColor: backgroundColor,
          foregroundColor: foregroundColor,
        ),
      ),
    );
  }
}

/// Standard padding for app bar leading (wraps [CustomBackButton] / [CustomCircleButton]).
const EdgeInsets _appBarLeadingPadding = EdgeInsets.only(
  left: 16,
  bottom: 8,
  top: 8,
);

/// This AppBar follows the consistent pattern used across all screens:
/// - Dark system overlay style
/// - Transparent material
/// - Standardized round, fixed-size leading button (white circle, black arrow)
/// - Consistent title styling
PreferredSizeWidget customAppBar({
  required BuildContext context,
  required String title,
  VoidCallback? onBackPressed,
  List<Widget>? actions,
  bool showBackButton = true,
  double? toolbarHeight,
  Widget? leading,
  Widget? titleWidget,
}) {
  return AppBar(
    systemOverlayStyle: SystemUiOverlayStyle.dark,
    forceMaterialTransparency: true,
    toolbarHeight: toolbarHeight,
    centerTitle: true,
    leadingWidth: showBackButton ? 16 + 40 : 0,
    leading: showBackButton
        ? (leading ??
            Padding(
              padding: _appBarLeadingPadding,
              child: CustomBackButton(onPressed: onBackPressed),
            ))
        : const SizedBox.shrink(),
    title: titleWidget ??
        Text(
          title,
          style: context.t1.copyWith(fontSize: 16),
        ),
    actions: actions,
  );
}

