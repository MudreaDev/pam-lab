import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// Frame width used in the Figma file. Everything is laid out in these
/// coordinates and scaled to the real screen width.
const double kDesignWidth = 375;

const kInk = Color(0xFF1D1F22);
const kBannerBg = Color(0xFFF8F8FA);
const kNeutral4 = Color(0xFF777E90);
const kNeutral3 = Color(0xFF353945);
const kGreen = Color(0xFF508A7B);
const kMuted = Color(0xFF8A8A8F);

/// Text style with an exact CSS-like line height (in px).
TextStyle ts(
  double size, {
  int weight = 400,
  Color color = Colors.black,
  double? lh,
  double ls = 0,
  String family = 'Outfit',
  TextDecoration? decoration,
}) {
  return TextStyle(
    fontFamily: family,
    fontSize: size,
    color: color,
    letterSpacing: ls,
    height: lh == null ? null : lh / size,
    leadingDistribution: TextLeadingDistribution.even,
    fontWeight: FontWeight.values[(weight ~/ 100) - 1],
    fontVariations: [FontVariation('wght', weight.toDouble())],
    decoration: decoration,
    decorationColor: color,
  );
}

/// Lays children out in Figma coordinates and scales them to the screen width.
class DesignCanvas extends StatelessWidget {
  const DesignCanvas({super.key, required this.height, required this.children});

  final double height;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, c) {
      final s = c.maxWidth / kDesignWidth;
      return SizedBox(
        width: c.maxWidth,
        height: height * s,
        child: FittedBox(
          alignment: Alignment.topLeft,
          fit: BoxFit.fill,
          child: SizedBox(
            width: kDesignWidth,
            height: height,
            child: Stack(children: children),
          ),
        ),
      );
    });
  }
}

Widget at(double l, double t, Widget child, {double? w, double? h}) =>
    Positioned(left: l, top: t, width: w, height: h, child: child);

Widget svg(String name, double l, double t, double w, double h, {Color? tint}) =>
    Positioned(
      left: l,
      top: t,
      width: w,
      height: h,
      child: SvgPicture.asset(
        'assets/svg/$name.svg',
        fit: BoxFit.fill,
        colorFilter:
            tint == null ? null : ColorFilter.mode(tint, BlendMode.srcIn),
      ),
    );

Widget box(double l, double t, double w, double h,
        {Color? color, double r = 0, BoxBorder? border, List<BoxShadow>? shadow}) =>
    Positioned(
      left: l,
      top: t,
      width: w,
      height: h,
      child: DecoratedBox(
        decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(r),
            border: border,
            boxShadow: shadow),
      ),
    );

/// A text with a fixed line box, positioned at (l, t).
Widget txt(String s, double l, double t, TextStyle style,
        {double? w, double? h, TextAlign align = TextAlign.left, int? maxLines}) =>
    Positioned(
      left: l,
      top: t,
      width: w,
      height: h,
      child: Text(s,
          textAlign: align,
          maxLines: maxLines,
          softWrap: w != null,
          overflow: TextOverflow.visible,
          style: style),
    );

/// Text vertically centred on [cy] (like Figma's `top: 50%; translate-y: -50%`).
Widget txtC(String s, double l, double cy, double lineH, TextStyle style,
        {double? w, TextAlign align = TextAlign.left}) =>
    Positioned(
      left: l,
      top: cy - lineH / 2,
      width: w,
      height: lineH,
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(s,
            textAlign: align,
            softWrap: false,
            overflow: TextOverflow.visible,
            style: style),
      ),
    );

/// Image clipped by a mask rectangle, like the Figma "Mask Group" nodes.
///
/// [mask]  – visible rounded rectangle (design coordinates)
/// [elem]  – the image layer's own box
/// [inner] – optional inner image box, relative to [elem] (for layers whose
///           picture is bigger than the layer and clipped by it)
Widget photo({
  required String asset,
  required Rect mask,
  required Rect elem,
  Rect? inner,
  BorderRadius radius = BorderRadius.zero,
  BoxFit fit = BoxFit.cover,
  Alignment alignment = Alignment.center,
}) {
  final image = inner == null
      ? SizedBox.expand(
          child: Image.asset(asset, fit: fit, alignment: alignment))
      : Stack(clipBehavior: Clip.none, children: [
          Positioned.fromRect(
              rect: inner,
              child: Image.asset(asset, fit: BoxFit.fill)),
        ]);
  return Positioned.fromRect(
    rect: mask,
    child: ClipRRect(
      borderRadius: radius,
      child: Stack(clipBehavior: Clip.none, children: [
        Positioned.fromRect(
          rect: elem.shift(-mask.topLeft),
          child: ClipRect(child: image),
        ),
      ]),
    ),
  );
}

/// Horizontal scroller whose content is laid out in design coordinates.
Widget hScroll(double top, double height, double contentWidth, List<Widget> kids,
        {double bleed = 0}) =>
    Positioned(
      left: 0,
      top: top - bleed,
      width: kDesignWidth,
      height: height + bleed * 2,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        clipBehavior: Clip.hardEdge,
        child: SizedBox(
          width: contentWidth,
          height: height + bleed * 2,
          child: Stack(clipBehavior: Clip.none, children: [
            Positioned(
              left: 0,
              top: bleed,
              width: contentWidth,
              height: height,
              child: Stack(clipBehavior: Clip.none, children: kids),
            ),
          ]),
        ),
      ),
    );

Widget tap(double l, double t, double w, double h, VoidCallback onTap) =>
    Positioned(
      left: l,
      top: t,
      width: w,
      height: h,
      child: GestureDetector(
          behavior: HitTestBehavior.opaque, onTap: onTap, child: const SizedBox()),
    );
