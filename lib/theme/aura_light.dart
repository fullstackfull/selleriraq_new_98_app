import 'dart:math' as math;

import 'package:flutter/material.dart';

/// The light of the garden: what is a gradient, a glow or an edge and never a word.
///
/// [AuraPalette] holds the plain colours. The two lights hold the same parts, so that a widget asks
/// for the part and never for the hour.
@immutable
class AuraLight {
  const AuraLight._({
    required this.ground,
    required this.fieldAbove,
    required this.fieldBelow,
    required this.pane,
    required this.paper,
    required this.paneShadow,
    required this.paneLamp,
    required this.edgeLamp,
    required this.edgeAbove,
    required this.edgeBelow,
    required this.stage,
    required this.stageAbove,
    required this.stageBelow,
    required this.flash,
    required this.lamp,
    required this.onLamp,
    required this.lampEdge,
    required this.lampShadow,
    required this.sheet,
    required this.glass,
    required this.glassEdge,
    required this.veil,
    required this.bar,
    required this.chosenBar,
    required this.liquid,
    required this.goal,
  });

  static const AuraLight night = AuraLight._(
    ground: <Color>[Color(0xFF1C0D06), Color(0xFF1C0E06), Color(0xFF24140D)],
    fieldAbove: Color(0x1CE5B695),
    fieldBelow: Color(0x38B27756),
    pane: <Color>[Color(0x5C6E4430), Color(0x753E251A), Color(0x8F2E1B12)],
    paper: <Color>[Color(0xFF372218), Color(0xFF2A1910), Color(0xFF25150E)],
    paneShadow: <BoxShadow>[],
    paneLamp: Color(0x0DF3CBAA),
    edgeLamp: Color(0xB3F8E1CD),
    edgeAbove: Color(0x2BEED8C5),
    edgeBelow: Color(0x0DEED8C5),
    stage: <Color>[Color(0x5C6E4430), Color(0x753E251A), Color(0x8F2E1B12)],
    stageAbove: Color(0x0FF3CBAA),
    stageBelow: Color(0x00000000),
    flash: Color(0x2BF6DBC3),
    lamp: sandLamp,
    onLamp: onSandLamp,
    lampEdge: Color(0x80F6EBD9),
    lampShadow: <BoxShadow>[
      BoxShadow(
          color: Color(0x73E5B695),
          blurRadius: 54,
          spreadRadius: -16,
          offset: Offset(0, 14)),
    ],
    sheet: <Color>[Color(0xFF573625), Color(0xFF4B2512)],
    glass: Color(0x9E4B2713),
    glassEdge: Color(0x33F5EADB),
    veil: Color(0x9E0D0503),
    bar: <Color>[Color(0xFFEF9F63), Color(0xFF844E33)],
    chosenBar: <Color>[Color(0xFFF5EAD9), Color(0xFFE7BFA0), Color(0xFFD99B70)],
    liquid: <Color>[Color(0xFFF7E8DC), Color(0xFFEF9F63), Color(0xFF7E4122)],
    goal: <Color>[Color(0xFF90583B), Color(0xFFEF9F63)],
  );

  static const AuraLight day = AuraLight._(
    ground: <Color>[Color(0xFFF9F0E8), Color(0xFFF7E8DB), Color(0xFFEEE0D5)],
    fieldAbove: Color(0xB3F9E9DC),
    fieldBelow: Color(0xB8E0C0AA),
    pane: <Color>[Color(0xF0FFFFFF), Color(0xD1FFFCF5), Color(0xC7FEFBF6)],
    paper: <Color>[Color(0xFFFEFEFE), Color(0xFFFEFBF5), Color(0xFFFAF3EA)],
    paneShadow: <BoxShadow>[
      BoxShadow(
          color: Color(0x405A3421),
          blurRadius: 36,
          spreadRadius: -26,
          offset: Offset(0, 26)),
      BoxShadow(color: Color(0x0D5A3422), blurRadius: 1, offset: Offset(0, 1)),
    ],
    paneLamp: Color(0x33F4EADF),
    edgeLamp: Color(0xFFFFFFFF),
    edgeAbove: Color(0xF2FFFFFF),
    edgeBelow: Color(0x1A5A3422),
    stage: <Color>[Color(0xFF4D2613), Color(0xFF351E13), Color(0xFF2C180F)],
    stageAbove: Color(0x1FF3CBAA),
    stageBelow: Color(0x57B27756),
    flash: Color(0x57F6C49A),
    lamp: <Color>[Color(0xFF8F5335), Color(0xFF6F3D25), Color(0xFF4B2614)],
    onLamp: Color(0xFFFBF3E8),
    lampEdge: Color(0x29FFFFFF),
    lampShadow: <BoxShadow>[
      BoxShadow(
          color: Color(0x994B2614),
          blurRadius: 40,
          spreadRadius: -18,
          offset: Offset(0, 26)),
    ],
    sheet: <Color>[Color(0xFFFFFFFF), Color(0xFFFEFCF6)],
    glass: Color(0xA8FFFFFF),
    glassEdge: Color(0xE6FFFFFF),
    veil: Color(0x613D2417),
    bar: <Color>[Color(0xFFAD7757), Color(0xFFE3BFA2)],
    chosenBar: <Color>[Color(0xFFAE653C), Color(0xFFD4844E), Color(0xFFF09B5B)],
    liquid: <Color>[Color(0xFFAB6E4D), Color(0xFF995C3C), Color(0xFF653A24)],
    goal: <Color>[Color(0xFF7D4322), Color(0xFFAD7757)],
  );

  /// The one solid lit card of a page burns in sand by day as well.
  static const List<Color> sandLamp = <Color>[
    Color(0xFFF5EAD9),
    Color(0xFFE7BFA0),
    Color(0xFFD99B70),
  ];
  static const Color onSandLamp = Color(0xFF351F15);

  static AuraLight of(BuildContext context) =>
      inBrightness(Theme.of(context).brightness);

  static AuraLight inBrightness(Brightness brightness) =>
      brightness == Brightness.dark ? night : day;

  final List<Color> ground;
  final Color fieldAbove;
  final Color fieldBelow;

  final List<Color> pane;

  /// [pane] where nothing may shine through: under a row that is pushed aside, behind a bar.
  final List<Color> paper;
  final List<BoxShadow> paneShadow;

  /// The light of the lamp in the ceiling on the face of a pane and on its upper edge.
  final Color paneLamp;
  final Color edgeLamp;
  final Color edgeAbove;
  final Color edgeBelow;

  /// The pane that leads a page: a piece of the night, by day as well.
  final List<Color> stage;
  final Color stageAbove;
  final Color stageBelow;

  /// What crosses a pane whose figures have changed.
  final Color flash;

  /// The main button and what is chosen.
  final List<Color> lamp;
  final Color onLamp;
  final Color lampEdge;
  final List<BoxShadow> lampShadow;

  final List<Color> sheet;
  final Color glass;
  final Color glassEdge;
  final Color veil;

  final List<Color> bar;
  final List<Color> chosenBar;

  /// The three depths of a liquid in a bottle, from its surface down.
  final List<Color> liquid;
  final List<Color> goal;

  LinearGradient get lampGradient => lampOf(lamp);

  LinearGradient get paneGradient => _downwards(pane);

  LinearGradient get paperGradient => _downwards(paper);

  static LinearGradient _downwards(List<Color> colors) => LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      stops: const <double>[0, .44, 1],
      colors: colors);

  LinearGradient get sheetGradient => LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      stops: const <double>[0, .22],
      colors: sheet);

  LinearGradient get barGradient => LinearGradient(
      begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: bar);

  LinearGradient get chosenBarGradient => LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      stops: const <double>[0, .46, 1],
      colors: chosenBar);

  /// Lamplight falls from the upper left in every language: it is a lamp in the room, not a word.
  static LinearGradient lampOf(List<Color> colors) => LinearGradient(
      begin: Alignment.centerLeft,
      end: Alignment.centerRight,
      stops: const <double>[0, .46, 1],
      transform: const _Slanting(),
      colors: colors);
}

/// Lays a gradient that runs from left to right at a slope of sixty degrees and lets it reach both
/// corners exactly, whatever the box: on a disc as on a button as wide as the page.
class _Slanting extends GradientTransform {
  const _Slanting();

  static const double _slope = math.pi / 3;

  @override
  Matrix4 transform(Rect bounds, {TextDirection? textDirection}) {
    final double reach =
        (bounds.width * math.cos(_slope) + bounds.height * math.sin(_slope)) /
            math.max(bounds.width, 1e-3);
    final Offset middle = bounds.center;

    return Matrix4.translationValues(middle.dx, middle.dy, 0)
      ..rotateZ(_slope)
      ..scaleByDouble(reach, reach, 1, 1)
      ..translateByDouble(-middle.dx, -middle.dy, 0, 1);
  }
}
