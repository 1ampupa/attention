import 'package:attention/core/audio/sound_service.dart';
import 'package:material_ui/material_ui.dart';

enum ButtonType { primary, secondary, destructive }

class AttentionButton extends StatelessWidget {
  final ButtonType type;
  final double borderSize;
  final Size size;
  final double textSize;
  final String textFontFamily;
  final double iconSize;
  final Color? iconColour;
  final Sound sound;
  final Widget? child;
  final VoidCallback? onPressed;

  const AttentionButton({
    super.key,
    this.type = ButtonType.primary,
    this.size = const Size(150,50),
    this.borderSize = 50,
    this.textSize = 18,
    this.textFontFamily = "IBM Plex Sans Thai",
    this.iconSize = 20,
    this.iconColour,
    this.sound = Sound.uiClick,
    required this.child,
    required this.onPressed,
  });

  // Get Button background and foreground colours
  (Color, Color) _getButtonColours(BuildContext context, ButtonType type) {
    return switch (type) {
      ButtonType.primary => (
        Theme.of(context).colorScheme.primary,
        Theme.of(context).colorScheme.secondary,
      ),
      ButtonType.secondary => (
        Theme.of(context).colorScheme.secondary,
        Theme.of(context).colorScheme.tertiary,
      ),
      ButtonType.destructive => (
        Theme.of(context).colorScheme.error,
        Theme.of(context).colorScheme.onError,
      ),
    };
  }

  void _handlePressed() {
    SoundService.playSoundEffect(sound);

    onPressed?.call();
  }

  @override
  Widget build(BuildContext context) {
    (Color, Color) buttonColours = _getButtonColours(context, type);
    return ElevatedButton(
      onPressed: onPressed != null ? _handlePressed : null,
      style: ElevatedButton.styleFrom(
        fixedSize: size,
        backgroundColor: buttonColours.$1,
        foregroundColor: buttonColours.$2,
        textStyle: TextStyle(fontFamily: textFontFamily, fontSize: textSize),
        iconColor: iconColour ?? buttonColours.$2,
        iconSize: iconSize,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(borderSize),
        ),
      ),
      child: child ?? Text("Button"),
    );
  }
}
