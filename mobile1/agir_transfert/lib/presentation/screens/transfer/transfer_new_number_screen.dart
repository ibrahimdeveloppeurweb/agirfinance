import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../core/theme/app_colors.dart';
import '../../../config/routes.dart';

class PhoneInputFormatter extends TextInputFormatter {
  final String hintPattern;

  PhoneInputFormatter(this.hintPattern);

  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    String digits = newValue.text.replaceAll(RegExp(r'\D'), '');
    int maxDigits = hintPattern.replaceAll(' ', '').length;
    
    if (digits.length > maxDigits) {
      digits = digits.substring(0, maxDigits);
    }
    
    String formatted = '';
    int digitIndex = 0;
    
    for (int i = 0; i < hintPattern.length; i++) {
      if (digitIndex >= digits.length) break;
      
      if (hintPattern[i] == ' ') {
        formatted += ' ';
      } else {
        formatted += digits[digitIndex];
        digitIndex++;
      }
    }
    
    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: formatted.length),
    );
  }
}

class TransferNewNumberScreen extends StatefulWidget {
  const TransferNewNumberScreen({Key? key}) : super(key: key);

  @override
  State<TransferNewNumberScreen> createState() => _TransferNewNumberScreenState();
}

class _TransferNewNumberScreenState extends State<TransferNewNumberScreen> {
  String _selectedFlag = '🇨🇮';
  String _selectedCode = '+225';
  String _currentHint = '0X XX XX XX XX';
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _nameController = TextEditingController();

  int get _requiredPhoneLength {
    final country = _countries.firstWhere(
      (c) => c['code'] == _selectedCode && c['flag'] == _selectedFlag,
      orElse: () => _countries.first,
    );
    return country['length'] as int;
  }

  bool get _isFormValid {
    final name = _nameController.text.trim();
    final phone = _phoneController.text.replaceAll(' ', '');
    return name.isNotEmpty && phone.length == _requiredPhoneLength;
  }

  final List<Map<String, dynamic>> _countries = [
    {'name': 'Côte d\'Ivoire', 'code': '+225', 'flag': '🇨🇮', 'length': 10, 'hint': '0X XX XX XX XX'},
    {'name': 'Sénégal', 'code': '+221', 'flag': '🇸🇳', 'length': 9, 'hint': 'XX XXX XX XX'},
    {'name': 'Mali', 'code': '+223', 'flag': '🇲🇱', 'length': 8, 'hint': 'XX XX XX XX'},
  ];

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  void _showCountryDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text(
            'Sélectionnez un pays',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
          ),
          contentPadding: const EdgeInsets.symmetric(vertical: 10),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          content: SizedBox(
            width: double.maxFinite,
            height: 300,
            child: ListView.builder(
              itemCount: _countries.length,
              itemBuilder: (context, index) {
                final country = _countries[index];
                final isSelected = _selectedCode == country['code'] && _selectedFlag == country['flag'];
                
                return InkWell(
                  onTap: () {
                    setState(() {
                      _selectedFlag = country['flag']!;
                      _selectedCode = country['code']!;
                      _currentHint = country['hint']!;
                      _phoneController.clear();
                    });
                    Navigator.pop(context);
                  },
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                    child: Row(
                      children: [
                        // Here we use emojis for the list, but we could use the blocks
                        Text(country['flag']!, style: const TextStyle(fontSize: 24)),
                        const SizedBox(width: 12),
                        Text(
                          country['name']!,
                          style: const TextStyle(fontSize: 16, color: Colors.black87),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          country['code']!,
                          style: const TextStyle(fontSize: 14, color: Colors.grey),
                        ),
                        const Spacer(),
                        Icon(
                          isSelected ? Icons.radio_button_checked : Icons.radio_button_off,
                          color: isSelected ? AppColors.primary : Colors.grey,
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Envoyer de l'Argent",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 18),
        ),
        centerTitle: false,
      ),
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverFillRemaining(
              hasScrollBody: false,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Nom complet',
                      style: TextStyle(color: AppColors.primary, fontSize: 14, fontWeight: FontWeight.w500),
                    ),
                    TextField(
                      controller: _nameController,
                      onChanged: (_) => setState(() {}),
                      decoration: InputDecoration(
                        enabledBorder: const UnderlineInputBorder(
                          borderSide: BorderSide(color: AppColors.primary),
                        ),
                        focusedBorder: const UnderlineInputBorder(
                          borderSide: BorderSide(color: AppColors.primary, width: 2),
                        ),
                      ),
                    ),
                    const SizedBox(height: 30),
                    const Text(
                      'Téléphone',
                      style: TextStyle(color: Colors.grey, fontSize: 14),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        // Country Code Selection (Clickable)
                        GestureDetector(
                          onTap: _showCountryDialog,
                          child: Container(
                            padding: const EdgeInsets.only(bottom: 8),
                            color: Colors.transparent,
                            child: Row(
                              children: [
                                // Determine if we show the block flag or emoji flag
                                if (_selectedCode == '+225')
                                  Container(
                                    width: 24,
                                    height: 16,
                                    child: Row(
                                      children: [
                                        Expanded(child: Container(color: Colors.orange)),
                                        Expanded(child: Container(color: Colors.white)),
                                        Expanded(child: Container(color: Colors.green)),
                                      ],
                                    ),
                                  )
                                else
                                  Text(_selectedFlag, style: const TextStyle(fontSize: 22)),
                                
                                const SizedBox(width: 8),
                                Text(
                                  _selectedCode,
                                  style: const TextStyle(fontSize: 16, color: Colors.black87),
                                ),
                                const SizedBox(width: 4),
                                const Icon(Icons.keyboard_arrow_down, size: 20, color: Colors.black87),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        // Phone input
                        Expanded(
                          child: TextField(
                            controller: _phoneController,
                            onChanged: (_) => setState(() {}),
                            keyboardType: TextInputType.phone,
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly,
                              PhoneInputFormatter(_currentHint),
                            ],
                            style: const TextStyle(
                              fontSize: 18,
                              letterSpacing: 1.5,
                              color: Colors.black87,
                              fontWeight: FontWeight.w500,
                            ),
                            decoration: InputDecoration(
                              hintText: _currentHint,
                              hintStyle: TextStyle(color: Colors.grey[400], fontSize: 16, letterSpacing: 0),
                              enabledBorder: UnderlineInputBorder(
                                borderSide: BorderSide(color: Colors.grey[300]!, width: 1),
                              ),
                              focusedBorder: const UnderlineInputBorder(
                                borderSide: BorderSide(color: AppColors.primary, width: 2),
                              ),
                              isDense: true,
                              contentPadding: const EdgeInsets.symmetric(vertical: 8),
                            ),
                          ),
                        ),
                      ],
                    ),
                    
                    const Spacer(),
                    
                    // Suivant button
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: _isFormValid ? () {
                          Navigator.pushNamed(
                            context, 
                            AppRoutes.transferAmount,
                            arguments: {
                              'name': _nameController.text.trim(),
                              'phone': '$_selectedCode ${_phoneController.text.trim()}',
                            }
                          );
                        } : null,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: _isFormValid ? AppColors.primary : AppColors.primary.withOpacity(0.5),
                          disabledBackgroundColor: AppColors.primary.withOpacity(0.5),
                          foregroundColor: Colors.white,
                          disabledForegroundColor: Colors.white70,
                          elevation: 0,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                        child: const Text(
                          'Suivant',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
