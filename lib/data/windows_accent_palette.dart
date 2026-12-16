import 'dart:math' as math;

import 'package:fluent_ui/fluent_ui.dart';

/// Generates the seven-color accent ramp used by Windows 11.
///
/// This follows a reverse-engineered approximation of Windows' custom-color
/// path. Windows does not publish the algorithm, so this is not a guarantee of
/// bit-for-bit parity with every Windows build.
class WindowsAccentPalette {
  const WindowsAccentPalette({
    required this.lightest,
    required this.lighter,
    required this.light,
    required this.accent,
    required this.dark,
    required this.darker,
    required this.darkest,
  });

  final Color lightest;
  final Color lighter;
  final Color light;
  final Color accent;
  final Color dark;
  final Color darker;
  final Color darkest;

  factory WindowsAccentPalette.fromColor(Color color) {
    final input = _Hsl.fromColor(color);
    final List<Color> colors;

    if (input.lightness < 0.25 ||
        input.lightness > 0.75 ||
        input.saturation < 0.15) {
      colors = _legacyHslPalette(input);
    } else {
      colors = _labPalette(color);
    }

    // Palette order: Light3, Light2, Light1, Accent, Dark1, Dark2, Dark3.
    return WindowsAccentPalette(
      lightest: colors[0],
      lighter: colors[1],
      light: colors[2],
      accent: colors[3],
      dark: colors[4],
      darker: colors[5],
      darkest: colors[6],
    );
  }

  AccentColor toFluentAccentColor() => AccentColor.swatch({
    'darkest': darkest,
    'darker': darker,
    'dark': dark,
    'normal': accent,
    'light': light,
    'lighter': lighter,
    'lightest': lightest,
  });

  static List<Color> _legacyHslPalette(_Hsl input) {
    final lightness = input.lightness.clamp(0.25, 0.75).toDouble();
    final scale = 4 * (0.5 - lightness).abs();
    const deltas = <double>[0.17, 0.10, 0.05, 0, -0.05, -0.10, -0.17];
    final offsets = deltas.map((delta) => scale * delta).toList();

    var shift = 0.0;
    if (lightness + offsets.first > 1) {
      shift = lightness + offsets.first - 1;
    } else if (lightness + offsets.last <= 0) {
      shift = lightness + offsets.last;
    }

    return List.generate(deltas.length, (index) {
      final shadeLightness = (lightness + offsets[index] - shift)
          .clamp(0.0, 1.0)
          .toDouble();
      return input.withLightness(shadeLightness).toColor(round: false);
    });
  }

  static List<Color> _labPalette(Color input) {
    final lab = _Lab.fromColor(input);
    final accent = _Lab(
      lab.lightness.clamp(49.0, 50.0).toDouble(),
      lab.a,
      lab.b,
    ).toColor();
    final darkEndpoint = _Lab(0, lab.a, lab.b).toColor();
    final lightEndpoint = _Lab(100, lab.a, lab.b).toColor();

    Color correctedMix(
      Color first,
      double firstWeight,
      Color second,
      double secondWeight,
    ) {
      final mixed = _mix(first, firstWeight, second, secondWeight);
      return _restoreSaturation(accent, mixed);
    }

    return <Color>[
      correctedMix(lightEndpoint, 0.82, accent, 0.18),
      correctedMix(lightEndpoint, 0.58, accent, 0.42),
      correctedMix(accent, 0.84, lightEndpoint, 0.16),
      accent,
      correctedMix(darkEndpoint, 0.22, accent, 0.78),
      correctedMix(accent, 0.50, darkEndpoint, 0.50),
      correctedMix(accent, 0.18, darkEndpoint, 0.82),
    ];
  }

  static Color _restoreSaturation(Color base, Color candidate) {
    final baseHsl = _Hsl.fromColor(base);
    final candidateHsl = _Hsl.fromColor(candidate);
    final saturation = math
        .max(baseHsl.saturation, candidateHsl.saturation)
        .toDouble();
    return _Hsl(candidateHsl.hue, saturation, candidateHsl.lightness).toColor();
  }

  static Color _mix(
    Color first,
    double firstWeight,
    Color second,
    double secondWeight,
  ) {
    int channel(double value) => value.round().clamp(0, 255).toInt();
    final firstArgb = first.toARGB32();
    final secondArgb = second.toARGB32();
    return Color.fromARGB(
      255,
      channel(_red(firstArgb) * firstWeight + _red(secondArgb) * secondWeight),
      channel(
        _green(firstArgb) * firstWeight + _green(secondArgb) * secondWeight,
      ),
      channel(
        _blue(firstArgb) * firstWeight + _blue(secondArgb) * secondWeight,
      ),
    );
  }
}

class _Hsl {
  const _Hsl(this.hue, this.saturation, this.lightness);

  final double hue;
  final double saturation;
  final double lightness;

  factory _Hsl.fromColor(Color color) {
    final argb = color.toARGB32();
    final red = _red(argb) / 255;
    final green = _green(argb) / 255;
    final blue = _blue(argb) / 255;
    final maxChannel = math.max(red, math.max(green, blue)).toDouble();
    final minChannel = math.min(red, math.min(green, blue)).toDouble();
    final lightness = (maxChannel + minChannel) / 2;

    if (maxChannel == minChannel) return _Hsl(0, 0, lightness);

    final delta = maxChannel - minChannel;
    final saturation = lightness > 0.5
        ? delta / (2 - maxChannel - minChannel)
        : delta / (maxChannel + minChannel);
    var hue = (maxChannel == red)
        ? (green - blue) / delta + (green < blue ? 6 : 0)
        : (maxChannel == green)
        ? (blue - red) / delta + 2
        : (red - green) / delta + 4;
    hue = hue.toDouble();
    hue *= 60;
    return _Hsl(hue, saturation, lightness);
  }

  _Hsl withLightness(double value) => _Hsl(hue, saturation, value);

  Color toColor({bool round = true}) {
    final h = (hue % 360) / 360;
    final s = saturation.clamp(0.0, 1.0).toDouble();
    final l = lightness.clamp(0.0, 1.0).toDouble();
    double red;
    double green;
    double blue;

    if (s == 0) {
      red = green = blue = l;
    } else {
      final q = l < 0.5 ? l * (1 + s) : l + s - l * s;
      final p = 2 * l - q;
      red = _hueToRgb(p, q, h + 1 / 3);
      green = _hueToRgb(p, q, h);
      blue = _hueToRgb(p, q, h - 1 / 3);
    }

    int channel(double value) {
      final scaled = (value.clamp(0.0, 1.0) * 255);
      return (round ? (scaled + 0.5).floor() : scaled.floor())
          .clamp(0, 255)
          .toInt();
    }

    return Color.fromARGB(255, channel(red), channel(green), channel(blue));
  }

  static double _hueToRgb(double p, double q, double t) {
    if (t < 0) t += 1;
    if (t > 1) t -= 1;
    if (t < 1 / 6) return p + (q - p) * 6 * t;
    if (t < 1 / 2) return q;
    if (t < 2 / 3) return p + (q - p) * (2 / 3 - t) * 6;
    return p;
  }
}

class _Lab {
  const _Lab(this.lightness, this.a, this.b);

  final double lightness;
  final double a;
  final double b;

  factory _Lab.fromColor(Color color) {
    final argb = color.toARGB32();
    final red = _srgbToLinear(_red(argb) / 255);
    final green = _srgbToLinear(_green(argb) / 255);
    final blue = _srgbToLinear(_blue(argb) / 255);
    final x = (0.4124 * red + 0.3576 * green + 0.1805 * blue) * 100;
    final y = (0.2126 * red + 0.7152 * green + 0.0722 * blue) * 100;
    final z = (0.0193 * red + 0.1192 * green + 0.9505 * blue) * 100;
    final fx = _labF(x / 95.047);
    final fy = _labF(y / 100);
    final fz = _labF(z / 108.883);
    return _Lab(116 * fy - 16, 500 * (fx - fy), 200 * (fy - fz));
  }

  Color toColor() {
    final fy = (lightness + 16) / 116;
    final fx = fy + a / 500;
    final fz = fy - b / 200;
    final x = 95.047 * _labFInverse(fx) / 100;
    final y = 100 * _labFInverse(fy) / 100;
    final z = 108.883 * _labFInverse(fz) / 100;
    final red = _linearToSrgb(3.2406 * x - 1.5372 * y - 0.4986 * z);
    final green = _linearToSrgb(-0.9689 * x + 1.8758 * y + 0.0415 * z);
    final blue = _linearToSrgb(0.0557 * x - 0.2040 * y + 1.0570 * z);

    int channel(double value) =>
        (value.clamp(0.0, 1.0) * 255 + 0.5).floor().clamp(0, 255).toInt();
    return Color.fromARGB(255, channel(red), channel(green), channel(blue));
  }

  static double _labF(double value) => value > 0.008856
      ? math.pow(value, 1 / 3).toDouble()
      : 7.787 * value + 16 / 116;

  static double _labFInverse(double value) {
    const threshold = 6 / 29;
    return value > threshold
        ? value * value * value
        : (value - 16 / 116) / 7.787;
  }

  static double _srgbToLinear(double value) => value <= 0.04045
      ? value / 12.92
      : math.pow((value + 0.055) / 1.055, 2.4).toDouble();

  static double _linearToSrgb(double value) => value <= 0.0031308
      ? 12.92 * value
      : 1.055 * math.pow(value, 1 / 2.4).toDouble() - 0.055;
}

int _red(int argb) => (argb >> 16) & 0xff;
int _green(int argb) => (argb >> 8) & 0xff;
int _blue(int argb) => argb & 0xff;
