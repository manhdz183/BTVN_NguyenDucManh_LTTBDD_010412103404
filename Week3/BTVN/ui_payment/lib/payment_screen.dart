import 'package:flutter/material.dart';
import 'payment_method.dart';

class PaymentScreen extends StatefulWidget {
  const PaymentScreen({super.key});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  PaymentMethod? selectedMethod;

  final List<PaymentMethod> methods = [
    PaymentMethod(
      name: 'PayPal',
      iconUrl: 'https://seeklogo.com/images/P/paypal-logo-FA22C7FA63-seeklogo.com.png',
      assetPath: 'assets/paypal.png',
    ),
    PaymentMethod(
      name: 'Google Pay',
      iconUrl: 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Google_Pay_Logo.svg/1200px-Google_Pay_Logo.svg.png',
      assetPath: 'assets/googlepay.png',
    ),
    PaymentMethod(
      name: 'Apple Pay',
      iconUrl: 'https://upload.wikimedia.org/wikipedia/commons/thumb/3/30/Apple_Pay_logo.svg/1200px-Apple_Pay_logo.svg.png',
      assetPath: 'assets/applepay.png',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Chọn hình thức thanh toán')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              const SizedBox(height: 12),

              // Top preview: big logo or placeholder
              Expanded(
                child: Column(
                  children: [
                    Expanded(
                      child: Center(
                        child: selectedMethod == null
                            ? Icon(Icons.credit_card, size: 96, color: Colors.grey[400])
                            : SizedBox(height: 120, child: _logoWidget(selectedMethod!, height: 120)),
                      ),
                    ),

                    const SizedBox(height: 12),

                    // Payment method list
                    Expanded(
                      child: ListView.separated(
                        itemCount: methods.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 12),
                        itemBuilder: (context, index) {
                          final method = methods[index];
                          final isSelected = method == selectedMethod;

                          return Material(
                            color: Colors.transparent,
                            child: InkWell(
                              borderRadius: BorderRadius.circular(12),
                              onTap: () {
                                Feedback.forTap(context);
                                debugPrint('Payment tile tapped: ${method.name}');
                                setState(() => selectedMethod = method);
                              },
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 200),
                                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(color: isSelected ? Colors.blue : Colors.grey.shade300, width: isSelected ? 2 : 1),
                                  boxShadow: [
                                    BoxShadow(
                                      // ignore: deprecated_member_use
                                      color: Colors.black.withOpacity(0.05),
                                      blurRadius: 8,
                                      offset: const Offset(0, 4),
                                    )
                                  ],
                                ),
                                child: Row(
                                  children: [
                                    Icon(isSelected ? Icons.radio_button_checked : Icons.radio_button_off, color: isSelected ? Colors.blue : Colors.grey),
                                    const SizedBox(width: 12),
                                    Expanded(child: Text(method.name, style: const TextStyle(fontSize: 16))),
                                    const SizedBox(width: 8),
                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(8),
                                      child: SizedBox(width: 56, height: 28, child: _logoWidget(method, width: 56, height: 28)),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 12),

              // Continue button
              SizedBox(
                width: double.infinity,
                height: 54,
                child: selectedMethod == null
                    ? ElevatedButton(
                        onPressed: null,
                        style: ElevatedButton.styleFrom(
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                        child: const Text('Continue'),
                      )
                    : ElevatedButton(
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Thanh toán bằng ${selectedMethod!.name}')));
                        },
                        style: ElevatedButton.styleFrom(
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          padding: EdgeInsets.zero,
                        ),
                        child: Ink(
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(colors: [Color(0xFF4B9BFF), Color(0xFF2B6EF6)]),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Container(
                            alignment: Alignment.center,
                            child: const Text('Continue', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                          ),
                        ),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _logoWidget(PaymentMethod method, {double? width, double? height}) {
    if (method.assetPath != null && method.assetPath!.isNotEmpty) {
      try {
        return Image.asset(
          method.assetPath!,
          width: width,
          height: height,
          fit: BoxFit.contain,
          errorBuilder: (context, error, stackTrace) => _networkOrFallback(method, width, height),
        );
      } catch (_) {
        return _networkOrFallback(method, width, height);
      }
    }

    return _networkOrFallback(method, width, height);
  }

  Widget _networkOrFallback(PaymentMethod method, double? width, double? height) {
    if (method.iconUrl.isNotEmpty) {
      return Image.network(
        method.iconUrl,
        width: width,
        height: height,
        fit: BoxFit.contain,
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child;
          return const Center(child: SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 1.5)));
        },
        errorBuilder: (context, error, stackTrace) => Icon(Icons.broken_image, size: (height ?? 24) - 4, color: Colors.grey[400]),
      );
    }

    return Icon(Icons.broken_image, size: (height ?? 24) - 4, color: Colors.grey[400]);
  }
}
