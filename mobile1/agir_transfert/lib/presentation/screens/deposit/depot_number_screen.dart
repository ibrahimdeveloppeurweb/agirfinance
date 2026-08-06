import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../config/routes.dart';

class DepotNumberScreen extends StatefulWidget {
  final String networkName;
  final Color color;
  final IconData icon;

  const DepotNumberScreen({
    Key? key,
    required this.networkName,
    required this.color,
    required this.icon,
  }) : super(key: key);

  @override
  State<DepotNumberScreen> createState() => _DepotNumberScreenState();
}

class _DepotNumberScreenState extends State<DepotNumberScreen> {
  final TextEditingController _phoneController = TextEditingController();
  final String _myNumber = '+225 05 55 56 84 05'; // Example user number

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  void _showAddNumberBottomSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
            left: 20,
            right: 20,
            top: 20,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const SizedBox(width: 24), // For balance
                  const Text(
                    'Ajouter un autre numéro',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              TextField(
                controller: _phoneController,
                keyboardType: TextInputType.phone,
                decoration: InputDecoration(
                  labelText: 'Numéro ${widget.networkName}',
                  hintText: '0X XX XX XX XX',
                  border: const UnderlineInputBorder(),
                  focusedBorder: const UnderlineInputBorder(
                    borderSide: BorderSide(color: AppColors.primary),
                  ),
                ),
                onChanged: (val) => setState(() {}),
              ),
              const SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                child: ValueListenableBuilder<TextEditingValue>(
                  valueListenable: _phoneController,
                  builder: (context, value, child) {
                    final cleanPhone = value.text.replaceAll(' ', '');
                    final isEnabled = cleanPhone.length == 10;
                    return ElevatedButton(
                      onPressed: isEnabled
                          ? () {
                              Navigator.pop(context); // Close bottom sheet
                              Navigator.pushNamed(
                                context,
                                AppRoutes.depotAmount,
                                arguments: {
                                  'networkName': widget.networkName,
                                  'phone': _phoneController.text.trim(),
                                  'color': widget.color,
                                  'icon': widget.icon,
                                },
                              );
                            }
                          : null,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: isEnabled ? AppColors.primary : Colors.grey[200],
                        foregroundColor: isEnabled ? Colors.white : Colors.grey,
                        disabledBackgroundColor: Colors.grey[200],
                        disabledForegroundColor: Colors.grey,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(25),
                        ),
                      ),
                      child: const Text('Continuer'),
                    );
                  },
                ),
              ),
              const SizedBox(height: 30),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100], // Match the grey background in screenshot
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Numéro',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.w500, fontSize: 20),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: CircleAvatar(
                backgroundColor: AppColors.primary.withOpacity(0.1),
                radius: 25,
                child: const Icon(Icons.person, color: AppColors.primary), // Placeholder avatar
              ),
              title: const Text(
                'Utiliser mon numéro',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
              ),
              subtitle: Text(
                _myNumber,
                style: TextStyle(fontSize: 14, color: Colors.grey[600]),
              ),
              trailing: const Icon(Icons.chevron_right, color: Colors.black54),
              onTap: () {
                Navigator.pushNamed(
                  context,
                  AppRoutes.depotAmount,
                  arguments: {
                    'networkName': widget.networkName,
                    'phone': _myNumber,
                    'color': widget.color,
                    'icon': widget.icon,
                  },
                );
              },
            ),
            const SizedBox(height: 16),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.add, color: AppColors.primary),
              ),
              title: const Text(
                'Ajouter un autre numéro',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
              ),
              subtitle: Text(
                'Utiliser autre numéro ${widget.networkName}',
                style: TextStyle(fontSize: 14, color: Colors.grey[600]),
              ),
              trailing: const Icon(Icons.chevron_right, color: Colors.black54),
              onTap: _showAddNumberBottomSheet,
            ),
          ],
        ),
      ),
    );
  }
}
