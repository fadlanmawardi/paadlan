class PaymentMethod {
  final String id;
  final String name;
  final String icon;
  final String description;
  final bool isActive;
  final String? accountNumber;
  final String? accountName;

  const PaymentMethod({
    required this.id,
    required this.name,
    required this.icon,
    required this.description,
    this.isActive = true,
    this.accountNumber,
    this.accountName,
  });

  // Factory constructor untuk membuat PaymentMethod dari Map (untuk API)
  factory PaymentMethod.fromMap(Map<String, dynamic> map) {
    return PaymentMethod(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      icon: map['icon'] ?? '',
      description: map['description'] ?? '',
      isActive: map['isActive'] ?? true,
      accountNumber: map['accountNumber'],
      accountName: map['accountName'],
    );
  }

  // Method untuk convert ke Map
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'icon': icon,
      'description': description,
      'isActive': isActive,
      'accountNumber': accountNumber,
      'accountName': accountName,
    };
  }

  // Copy with method untuk immutability
  PaymentMethod copyWith({
    String? id,
    String? name,
    String? icon,
    String? description,
    bool? isActive,
    String? accountNumber,
    String? accountName,
  }) {
    return PaymentMethod(
      id: id ?? this.id,
      name: name ?? this.name,
      icon: icon ?? this.icon,
      description: description ?? this.description,
      isActive: isActive ?? this.isActive,
      accountNumber: accountNumber ?? this.accountNumber,
      accountName: accountName ?? this.accountName,
    );
  }
}

// Data dummy metode pembayaran
final List<PaymentMethod> dummyPaymentMethods = [
  // Transfer Bank
  const PaymentMethod(
    id: 'bca',
    name: 'BCA Transfer',
    icon: '🏦',
    description: 'Transfer via BCA',
    accountNumber: '1234567890',
    accountName: 'SMK Product App',
  ),
  const PaymentMethod(
    id: 'mandiri',
    name: 'Mandiri Transfer',
    icon: '🏦',
    description: 'Transfer via Mandiri',
    accountNumber: '0987654321',
    accountName: 'SMK Product App',
  ),
  const PaymentMethod(
    id: 'bni',
    name: 'BNI Transfer',
    icon: '🏦',
    description: 'Transfer via BNI',
    accountNumber: '1122334455',
    accountName: 'SMK Product App',
  ),
  const PaymentMethod(
    id: 'bri',
    name: 'BRI Transfer',
    icon: '🏦',
    description: 'Transfer via BRI',
    accountNumber: '5566778899',
    accountName: 'SMK Product App',
  ),

  // E-Wallet
  const PaymentMethod(
    id: 'gopay',
    name: 'GoPay',
    icon: '💚',
    description: 'Pembayaran via GoPay',
  ),
  const PaymentMethod(
    id: 'ovo',
    name: 'OVO',
    icon: '🟣',
    description: 'Pembayaran via OVO',
  ),
  const PaymentMethod(
    id: 'dana',
    name: 'DANA',
    icon: '🔵',
    description: 'Pembayaran via DANA',
  ),
  const PaymentMethod(
    id: 'shopeepay',
    name: 'ShopeePay',
    icon: '🟠',
    description: 'Pembayaran via ShopeePay',
  ),

  // COD (Cash on Delivery)
  const PaymentMethod(
    id: 'cod',
    name: 'Cash on Delivery',
    icon: '💵',
    description: 'Bayar di tempat saat barang diterima',
  ),

  // Minimarket
  const PaymentMethod(
    id: 'alfamart',
    name: 'Alfamart',
    icon: '🛒',
    description: 'Pembayaran via Alfamart',
  ),
  const PaymentMethod(
    id: 'indomaret',
    name: 'Indomaret',
    icon: '🛒',
    description: 'Pembayaran via Indomaret',
  ),

   const PaymentMethod(
    id: 'alfamidi',
    name: 'Alfamidi',
    icon: '🛒',
    description: 'Pembayaran via Alfamidi',
  ),

  // Kartu Kredit/Debit (untuk simulasi)
  const PaymentMethod(
    id: 'credit_card',
    name: 'Kartu Kredit',
    icon: '💳',
    description: 'Pembayaran via Kartu Kredit/Debit',
    isActive: false, // Disabled untuk simulasi
  ),
];

// Helper methods untuk filter metode pembayaran
List<PaymentMethod> getActivePaymentMethods() {
  return dummyPaymentMethods.where((method) => method.isActive).toList();
}

List<PaymentMethod> getBankTransferMethods() {
  return dummyPaymentMethods
      .where((method) => method.description.contains('Transfer') && method.isActive)
      .toList();
}

List<PaymentMethod> getEWalletMethods() {
  return dummyPaymentMethods
      .where((method) =>
          ['gopay', 'ovo', 'dana', 'shopeepay'].contains(method.id) &&
          method.isActive)
      .toList();
}

List<PaymentMethod> getMinimarketMethods() {
  return dummyPaymentMethods
      .where((method) =>
          ['alfamart', 'indomaret'].contains(method.id) && method.isActive)
      .toList();
}

PaymentMethod? getPaymentMethodById(String id) {
  try {
    return dummyPaymentMethods.firstWhere((method) => method.id == id);
  } catch (e) {
    return null;
  }
}

// Kategori metode pembayaran
enum PaymentCategory {
  bankTransfer,
  eWallet,
  cod,
  minimarket,
  creditCard,
}

extension PaymentCategoryExtension on PaymentCategory {
  String get displayName {
    switch (this) {
      case PaymentCategory.bankTransfer:
        return 'Transfer Bank';
      case PaymentCategory.eWallet:
        return 'E-Wallet';
      case PaymentCategory.cod:
        return 'Cash on Delivery';
      case PaymentCategory.minimarket:
        return 'Minimarket';
      case PaymentCategory.creditCard:
        return 'Kartu Kredit';
    }
  }

  String get icon {
    switch (this) {
      case PaymentCategory.bankTransfer:
        return '🏦';
      case PaymentCategory.eWallet:
        return '📱';
      case PaymentCategory.cod:
        return '💵';
      case PaymentCategory.minimarket:
        return '🛒';
      case PaymentCategory.creditCard:
        return '💳';
    }
  }
}

// Helper untuk mendapatkan metode pembayaran berdasarkan kategori
List<PaymentMethod> getPaymentMethodsByCategory(PaymentCategory category) {
  switch (category) {
    case PaymentCategory.bankTransfer:
      return getBankTransferMethods();
    case PaymentCategory.eWallet:
      return getEWalletMethods();
    case PaymentCategory.cod:
      return dummyPaymentMethods
          .where((method) => method.id == 'cod' && method.isActive)
          .toList();
    case PaymentCategory.minimarket:
      return getMinimarketMethods();
    case PaymentCategory.creditCard:
      return dummyPaymentMethods
          .where((method) => method.id == 'credit_card' && method.isActive)
          .toList();
  }
}
