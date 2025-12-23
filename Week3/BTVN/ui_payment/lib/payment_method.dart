class PaymentMethod {
  final String name;
  final String iconUrl;
  final String? assetPath;

  PaymentMethod({
    required this.name,
    required this.iconUrl,
    this.assetPath,
  });
}