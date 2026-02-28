class CourierService {
  final String id;
  final String name;
  final String icon;
  final String description;
  final bool isActive;
  final List<CourierOption> services;

  const CourierService({
    required this.id,
    required this.name,
    required this.icon,
    required this.description,
    this.isActive = true,
    required this.services,
  });

  // Factory constructor untuk membuat CourierService dari Map
  factory CourierService.fromMap(Map<String, dynamic> map) {
    return CourierService(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      icon: map['icon'] ?? '',
      description: map['description'] ?? '',
      isActive: map['isActive'] ?? true,
      services: (map['services'] as List<dynamic>?)
              ?.map((service) => CourierOption.fromMap(service))
              .toList() ??
          [],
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
      'services': services.map((service) => service.toMap()).toList(),
    };
  }

  // Copy with method untuk immutability
  CourierService copyWith({
    String? id,
    String? name,
    String? icon,
    String? description,
    bool? isActive,
    List<CourierOption>? services,
  }) {
    return CourierService(
      id: id ?? this.id,
      name: name ?? this.name,
      icon: icon ?? this.icon,
      description: description ?? this.description,
      isActive: isActive ?? this.isActive,
      services: services ?? this.services,
    );
  }
}

class CourierOption {
  final String id;
  final String name;
  final String description;
  final int cost;
  final String estimatedDelivery; // contoh: "2-3 hari", "1 hari", "Express"
  final bool isActive;

  const CourierOption({
    required this.id,
    required this.name,
    required this.description,
    required this.cost,
    required this.estimatedDelivery,
    this.isActive = true,
  });

  // Factory constructor untuk membuat CourierOption dari Map
  factory CourierOption.fromMap(Map<String, dynamic> map) {
    return CourierOption(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      description: map['description'] ?? '',
      cost: map['cost'] ?? 0,
      estimatedDelivery: map['estimatedDelivery'] ?? '',
      isActive: map['isActive'] ?? true,
    );
  }

  // Method untuk convert ke Map
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'cost': cost,
      'estimatedDelivery': estimatedDelivery,
      'isActive': isActive,
    };
  }

  // Copy with method untuk immutability
  CourierOption copyWith({
    String? id,
    String? name,
    String? description,
    int? cost,
    String? estimatedDelivery,
    bool? isActive,
  }) {
    return CourierOption(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      cost: cost ?? this.cost,
      estimatedDelivery: estimatedDelivery ?? this.estimatedDelivery,
      isActive: isActive ?? this.isActive,
    );
  }
}

// Data dummy kurir pengiriman
final List<CourierService> dummyCourierServices = [
  // JNE
  CourierService(
    id: 'jne',
    name: 'JNE',
    icon: '📦',
    description: 'Jalur Nugraha Ekakurir - Pengiriman terpercaya',
    services: [
      CourierOption(
        id: 'jne_reg',
        name: 'JNE Reguler',
        description: 'Pengiriman reguler dengan harga terjangkau',
        cost: 9000,
        estimatedDelivery: '2-3 hari',
      ),
      CourierOption(
        id: 'jne_yes',
        name: 'JNE YES',
        description: 'Pengiriman express dengan jaminan 1 hari sampai',
        cost: 18000,
        estimatedDelivery: '1 hari',
      ),
      CourierOption(
        id: 'jne_oke',
        name: 'JNE OKE',
        description: 'Pengiriman hemat untuk paket ringan',
        cost: 7000,
        estimatedDelivery: '3-5 hari',
      ),
    ],
  ),

  // TIKI
  CourierService(
    id: 'tiki',
    name: 'TIKI',
    icon: '🚚',
    description: 'Titipan Kilat - Cepat dan aman',
    services: [
      CourierOption(
        id: 'tiki_reg',
        name: 'TIKI Reguler',
        description: 'Pengiriman reguler dengan pelacakan lengkap',
        cost: 8500,
        estimatedDelivery: '2-4 hari',
      ),
      CourierOption(
        id: 'tiki_ons',
        name: 'TIKI ONS',
        description: 'Over Night Service - Pengiriman dalam 1 hari',
        cost: 25000,
        estimatedDelivery: '1 hari',
      ),
      CourierOption(
        id: 'tiki_eco',
        name: 'TIKI ECO',
        description: 'Pengiriman ekonomis untuk paket besar',
        cost: 6500,
        estimatedDelivery: '4-6 hari',
      ),
    ],
  ),

  // POS Indonesia
  CourierService(
    id: 'pos',
    name: 'POS Indonesia',
    icon: '🇮🇩',
    description: 'Pos Indonesia - Jaringan terluas di Indonesia',
    services: [
      CourierOption(
        id: 'pos_kilat',
        name: 'POS Kilat Khusus',
        description: 'Pengiriman kilat dengan jaminan waktu',
        cost: 12000,
        estimatedDelivery: '2-3 hari',
      ),
      CourierOption(
        id: 'pos_express',
        name: 'POS Express Next Day',
        description: 'Pengiriman express sampai besok hari',
        cost: 22000,
        estimatedDelivery: '1 hari',
      ),
    ],
  ),

  // SiCepat
  CourierService(
    id: 'sicepat',
    name: 'SiCepat',
    icon: '⚡',
    description: 'SiCepat - Cepat, Aman, Terpercaya',
    services: [
      CourierOption(
        id: 'sicepat_reg',
        name: 'SiCepat Reguler',
        description: 'Pengiriman reguler dengan harga bersaing',
        cost: 8000,
        estimatedDelivery: '2-3 hari',
      ),
      CourierOption(
        id: 'sicepat_best',
        name: 'SiCepat BEST',
        description: 'Pengiriman express dengan garansi sampai',
        cost: 15000,
        estimatedDelivery: '1-2 hari',
      ),
      CourierOption(
        id: 'sicepat_halu',
        name: 'SiCepat HALU',
        description: 'Pengiriman hemat untuk daerah terpencil',
        cost: 6000,
        estimatedDelivery: '3-7 hari',
      ),
    ],
  ),

  // J&T Express
  CourierService(
    id: 'jnt',
    name: 'J&T Express',
    icon: '🚀',
    description: 'J&T Express - Cepat sampai tujuan',
    services: [
      CourierOption(
        id: 'jnt_reg',
        name: 'J&T Reguler',
        description: 'Pengiriman reguler dengan tracking real-time',
        cost: 9500,
        estimatedDelivery: '2-3 hari',
      ),
      CourierOption(
        id: 'jnt_express',
        name: 'J&T Express',
        description: 'Pengiriman express dengan prioritas tinggi',
        cost: 17000,
        estimatedDelivery: '1 hari',
      ),
    ],
  ),

  // Wahana
  CourierService(
    id: 'wahana',
    name: 'Wahana',
    icon: '✈️',
    description: 'Wahana Prestasi Logistik - Pengiriman terdepan',
    services: [
      CourierOption(
        id: 'wahana_reg',
        name: 'Wahana Reguler',
        description: 'Pengiriman reguler dengan cakupan luas',
        cost: 7500,
        estimatedDelivery: '2-4 hari',
      ),
      CourierOption(
        id: 'wahana_express',
        name: 'Wahana Express',
        description: 'Pengiriman express untuk kebutuhan urgent',
        cost: 14000,
        estimatedDelivery: '1-2 hari',
      ),
    ],
  ),

  // Ninja Xpress
  CourierService(
    id: 'ninja',
    name: 'Ninja Xpress',
    icon: '🥷',
    description: 'Ninja Xpress - Cepat seperti ninja',
    services: [
      CourierOption(
        id: 'ninja_reg',
        name: 'Ninja Reguler',
        description: 'Pengiriman reguler dengan harga terjangkau',
        cost: 8500,
        estimatedDelivery: '2-3 hari',
      ),
      CourierOption(
        id: 'ninja_instant',
        name: 'Ninja Instant',
        description: 'Pengiriman instant dalam kota',
        cost: 20000,
        estimatedDelivery: '6-12 jam',
      ),
    ],
  ),

  // AnterAja
  CourierService(
    id: 'anteraja',
    name: 'AnterAja',
    icon: '📬',
    description: 'AnterAja - Antar ke mana saja',
    services: [
      CourierOption(
        id: 'anteraja_reg',
        name: 'AnterAja Reguler',
        description: 'Pengiriman reguler dengan jaminan aman',
        cost: 7800,
        estimatedDelivery: '2-4 hari',
      ),
      CourierOption(
        id: 'anteraja_same_day',
        name: 'AnterAja Same Day',
        description: 'Pengiriman dalam hari yang sama',
        cost: 25000,
        estimatedDelivery: 'Same day',
      ),
    ],
  ),
];

// Helper methods untuk filter kurir
List<CourierService> getActiveCourierServices() {
  return dummyCourierServices.where((courier) => courier.isActive).toList();
}

List<CourierOption> getAllCourierOptions() {
  return dummyCourierServices
      .where((courier) => courier.isActive)
      .expand((courier) => courier.services.where((service) => service.isActive))
      .toList();
}

CourierService? getCourierServiceById(String id) {
  try {
    return dummyCourierServices.firstWhere((courier) => courier.id == id);
  } catch (e) {
    return null;
  }
}

CourierOption? getCourierOptionById(String courierId, String optionId) {
  final courier = getCourierServiceById(courierId);
  if (courier == null) return null;

  try {
    return courier.services.firstWhere((option) => option.id == optionId);
  } catch (e) {
    return null;
  }
}

// Filter berdasarkan estimasi pengiriman
List<CourierOption> getExpressCourierOptions() {
  return getAllCourierOptions()
      .where((option) =>
          option.estimatedDelivery.contains('1 hari') ||
          option.estimatedDelivery.contains('Same day') ||
          option.estimatedDelivery.contains('6-12 jam'))
      .toList();
}

List<CourierOption> getRegularCourierOptions() {
  return getAllCourierOptions()
      .where((option) =>
          !option.estimatedDelivery.contains('1 hari') &&
          !option.estimatedDelivery.contains('Same day') &&
          !option.estimatedDelivery.contains('6-12 jam'))
      .toList();
}

List<CourierOption> getCheapCourierOptions({int maxCost = 10000}) {
  return getAllCourierOptions()
      .where((option) => option.cost <= maxCost)
      .toList();
}

// Kategori kurir berdasarkan kecepatan
enum CourierSpeed {
  instant,    // 6-12 jam, same day
  express,    // 1 hari
  regular,    // 2-4 hari
  economy,    // 4-7 hari+
}

extension CourierSpeedExtension on CourierSpeed {
  String get displayName {
    switch (this) {
      case CourierSpeed.instant:
        return 'Instant';
      case CourierSpeed.express:
        return 'Express';
      case CourierSpeed.regular:
        return 'Reguler';
      case CourierSpeed.economy:
        return 'Ekonomi';
    }
  }

  String get icon {
    switch (this) {
      case CourierSpeed.instant:
        return '⚡';
      case CourierSpeed.express:
        return '🚀';
      case CourierSpeed.regular:
        return '📦';
      case CourierSpeed.economy:
        return '🐌';
    }
  }
}

CourierSpeed getCourierSpeed(String estimatedDelivery) {
  if (estimatedDelivery.contains('6-12 jam') || estimatedDelivery.contains('Same day')) {
    return CourierSpeed.instant;
  } else if (estimatedDelivery.contains('1 hari')) {
    return CourierSpeed.express;
  } else if (estimatedDelivery.contains('2-4 hari') || estimatedDelivery.contains('2-3 hari')) {
    return CourierSpeed.regular;
  } else {
    return CourierSpeed.economy;
  }
}

// Helper untuk mendapatkan opsi kurir berdasarkan kecepatan
List<CourierOption> getCourierOptionsBySpeed(CourierSpeed speed) {
  return getAllCourierOptions()
      .where((option) => getCourierSpeed(option.estimatedDelivery) == speed)
      .toList();
}
