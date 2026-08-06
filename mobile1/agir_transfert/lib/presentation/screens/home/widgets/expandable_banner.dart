import 'package:flutter/material.dart';

class ExpandableBanner extends StatefulWidget {
  final String title;
  final String contentExpanded;
  final String contentCollapsed;
  final String buttonTextExpanded;
  final Color buttonColor;

  const ExpandableBanner({
    Key? key,
    this.title = 'Bienvenue chez Push',
    this.contentExpanded = 'Complétez votre identification sous 10 jours pour profiter pleinement de votre compte Push !',
    this.contentCollapsed = 'Identifiez-vous et débloquez votre compte !',
    this.buttonTextExpanded = 'Identifiez-vous !',
    this.buttonColor = const Color(0xFF0F3E4B),
  }) : super(key: key);

  @override
  State<ExpandableBanner> createState() => _ExpandableBannerState();
}

class _ExpandableBannerState extends State<ExpandableBanner> {
  bool _isExpanded = true;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFFDE482), // Yellowish background from screenshot
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                widget.title,
                style: const TextStyle(
                  color: Color(0xFF0F3E4B), // Dark teal
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              GestureDetector(
                onTap: () {
                  setState(() {
                    _isExpanded = !_isExpanded;
                  });
                },
                child: Icon(
                  _isExpanded ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
                  color: const Color(0xFF0F3E4B),
                ),
              ),
            ],
          ),
          if (_isExpanded) ...[
            const SizedBox(height: 8),
            Text(
              widget.contentExpanded,
              style: const TextStyle(
                color: Color(0xFF0F3E4B),
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: widget.buttonColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
                minimumSize: Size.zero,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              child: Text(
                widget.buttonTextExpanded,
                style: const TextStyle(color: Colors.white, fontSize: 13),
              ),
            ),
          ] else ...[
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: widget.buttonColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                minimumSize: Size.zero,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              child: Text(
                widget.contentCollapsed,
                style: const TextStyle(color: Colors.white, fontSize: 13),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
