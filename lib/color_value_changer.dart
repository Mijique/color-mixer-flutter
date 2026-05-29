import 'package:flutter/material.dart';
import 'color_circle.dart';

class ColorValueChanger extends StatefulWidget {
  const ColorValueChanger({super.key});

  @override
  State<ColorValueChanger> createState() => _ColorValueChangerState();
}

class _ColorValueChangerState extends State<ColorValueChanger> {
  int _red = 128;
  int _green = 64;
  int _blue = 200;

  void _onRedChanged(double value) {
    setState(() {
      _red = value.round();
    });
  }

  void _onGreenChanged(double value) {
    setState(() {
      _green = value.round();
    });
  }

  void _onBlueChanged(double value) {
    setState(() {
      _blue = value.round();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6FB),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          '🎨 Color Mixer',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 22,
            letterSpacing: 1,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Color Circle
            Center(
              child: ColorCircle(
                red: _red,
                green: _green,
                blue: _blue,
              ),
            ),

            const SizedBox(height: 40),

            // Sliders Card
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.07),
                    blurRadius: 20,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                children: [
                  _RGBSlider(
                    label: 'Red',
                    value: _red.toDouble(),
                    activeColor: const Color(0xFFE53935),
                    onChanged: _onRedChanged,
                  ),
                  const SizedBox(height: 20),
                  _RGBSlider(
                    label: 'Green',
                    value: _green.toDouble(),
                    activeColor: const Color(0xFF43A047),
                    onChanged: _onGreenChanged,
                  ),
                  const SizedBox(height: 20),
                  _RGBSlider(
                    label: 'Blue',
                    value: _blue.toDouble(),
                    activeColor: const Color(0xFF1E88E5),
                    onChanged: _onBlueChanged,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// A single labeled RGB slider row.
class _RGBSlider extends StatelessWidget {
  final String label;
  final double value;
  final Color activeColor;
  final ValueChanged<double> onChanged;

  const _RGBSlider({
    required this.label,
    required this.value,
    required this.activeColor,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Container(
                  width: 14,
                  height: 14,
                  decoration: BoxDecoration(
                    color: activeColor,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: activeColor,
                    letterSpacing: 0.5,
                  ),
                ),
              ],
            ),
            Container(
              width: 48,
              alignment: Alignment.center,
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: activeColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                value.round().toString(),
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: activeColor,
                ),
              ),
            ),
          ],
        ),
        SliderTheme(
          data: SliderTheme.of(context).copyWith(
            activeTrackColor: activeColor,
            inactiveTrackColor: activeColor.withOpacity(0.15),
            thumbColor: activeColor,
            overlayColor: activeColor.withOpacity(0.18),
            trackHeight: 6,
            thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 12),
          ),
          child: Slider(
            min: 0,
            max: 255,
            value: value,
            onChanged: onChanged,
          ),
        ),
      ],
    );
  }
}