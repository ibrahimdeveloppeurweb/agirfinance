import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:qr_flutter/qr_flutter.dart';
import '../../../core/theme/app_colors.dart';

class QrScannerScreen extends StatefulWidget {
  const QrScannerScreen({Key? key}) : super(key: key);

  @override
  State<QrScannerScreen> createState() => _QrScannerScreenState();
}

class _QrScannerScreenState extends State<QrScannerScreen> {
  final MobileScannerController _controller = MobileScannerController(
    formats: const [BarcodeFormat.qrCode],
    returnImage: false,
    detectionSpeed: DetectionSpeed.noDuplicates,
  );
  bool _isScannerMode = false; // False = Mon QR, True = Scanner

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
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
        actions: [
          if (_isScannerMode)
            IconButton(
              icon: ValueListenableBuilder<MobileScannerState>(
                valueListenable: _controller,
                builder: (context, state, child) {
                  switch (state.torchState) {
                    case TorchState.off:
                    case TorchState.auto:
                    case TorchState.unavailable:
                      return const Icon(Icons.flash_off, color: Colors.grey);
                    case TorchState.on:
                      return const Icon(Icons.flash_on, color: Colors.amber);
                  }
                },
              ),
              onPressed: () async {
                if (_controller.value.torchState == TorchState.unavailable) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('La torche n\'est pas disponible sur cet appareil (ou émulateur).')),
                  );
                  return;
                }
                await _controller.toggleTorch();
              },
            ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: _isScannerMode ? _buildScannerView() : _buildMyQrView(),
            ),
            
            // Bottom Tab Toggle
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 24.0),
              child: Container(
                height: 50,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(25),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            _isScannerMode = false;
                          });
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            color: !_isScannerMode ? const Color(0xFFEEF0FF) : Colors.transparent,
                            borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(25),
                              bottomLeft: Radius.circular(25),
                            ),
                          ),
                          child: Center(
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.qr_code_2,
                                  color: !_isScannerMode ? Colors.black : Colors.grey.shade600,
                                  size: 18,
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  'Mon QR',
                                  style: TextStyle(
                                    color: !_isScannerMode ? Colors.black : Colors.grey.shade600,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          setState(() {
                            _isScannerMode = true;
                          });
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            color: _isScannerMode ? const Color(0xFFEEF0FF) : Colors.transparent,
                            borderRadius: const BorderRadius.only(
                              topRight: Radius.circular(25),
                              bottomRight: Radius.circular(25),
                            ),
                          ),
                          child: Center(
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.camera_alt_outlined,
                                  color: _isScannerMode ? Colors.black : Colors.grey.shade600,
                                  size: 18,
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  'Scanner',
                                  style: TextStyle(
                                    color: _isScannerMode ? Colors.black : Colors.grey.shade600,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMyQrView() {
    return Container(
      width: double.infinity,
      child: Column(
        key: const ValueKey('my_qr'),
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
        Stack(
          alignment: Alignment.center,
          children: [
            QrImageView(
              data: 'agir_transfert_user_12345',
              version: QrVersions.auto,
              size: 280.0,
              errorStateBuilder: (cxt, err) {
                return const Center(
                  child: Text("Erreur de code QR", textAlign: TextAlign.center),
                );
              },
            ),
            Container(
              width: 50,
              height: 50,
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.rectangle,
              ),
              child: const Center(
                child: Text('a', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 32, fontStyle: FontStyle.italic, color: Colors.black)),
              ),
            )
          ],
        ),
        const SizedBox(height: 60), // Espace fixe au lieu d'un Spacer qui pousse tout
        TextButton.icon(
          onPressed: () {},
          icon: const Icon(Icons.share_outlined, color: AppColors.primary),
          label: const Text(
            'Partager mon code QR',
            style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold, fontSize: 16),
          ),
        ),
      ],
      ),
    );
  }

  Widget _buildScannerView() {
    return Container(
      key: const ValueKey('scanner'),
      margin: const EdgeInsets.symmetric(horizontal: 20),
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color(0xFF333333),
        borderRadius: BorderRadius.circular(32),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 300,
            height: 300,
            decoration: BoxDecoration(
              color: Colors.black, // Visible fallback if camera fails
              borderRadius: BorderRadius.circular(32),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(32),
              child: MobileScanner(
                controller: _controller,
                fit: BoxFit.cover,
                errorBuilder: (context, error, child) {
                  return const Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.videocam_off, color: Colors.white54, size: 48),
                        SizedBox(height: 8),
                        Text('Caméra indisponible', style: TextStyle(color: Colors.white54)),
                      ],
                    ),
                  );
                },
                onDetect: (capture) {
                  final List<Barcode> barcodes = capture.barcodes;
                  if (barcodes.isNotEmpty) {
                    final String? code = barcodes.first.rawValue;
                    if (code != null) {
                      _controller.stop();
                      Navigator.pop(context, code);
                    }
                  }
                },
              ),
            ),
          ),
          const SizedBox(height: 40),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: const Text(
              'Scannez un code QR pour faire un transfert AGIR',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
