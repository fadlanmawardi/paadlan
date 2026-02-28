import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;
import 'package:smk_product_app/pages/kurir.dart';
import 'package:smk_product_app/pages/metode.dart';
import '../config/env.dart';

class CheckoutProvider extends ChangeNotifier {
  /// =========================
  /// DATA FORM
  /// =========================
  String _customerName = '';
  String _phoneNumber = '';
  String _address = '';

  Kurir? _selectedCourier;
  Metode? _selectedPaymentMethod;

  /// =========================
  /// GETTERS
  /// =========================
  String get customerName => _customerName;
  String get phoneNumber => _phoneNumber;
  String get address => _address;

  Kurir? get selectedCourier => _selectedCourier;
  Metode? get selectedPaymentMethod => _selectedPaymentMethod;

  List<Kurir> get dataKurir => dataKurir;
  List<Metode> get dataMetode => dataMetode;

  /// =========================
  /// SETTERS
  /// =========================
  void setCustomerName(String value) {
    _customerName = value;
    notifyListeners();
  }

  void setPhoneNumber(String value) {
    _phoneNumber = value;
    notifyListeners();
  }

  void setAddress(String value) {
    _address = value;
    notifyListeners();
  }

  void setSelectedCourier(Kurir? value) {
    _selectedCourier = value;
    notifyListeners();
  }

  void setSelectedPaymentMethod(Metode? value) {
    _selectedPaymentMethod = value;
    notifyListeners();
  }

  /// =========================
  /// VALIDASI FORM
  /// =========================
  bool get isFormValid {
    return _customerName.isNotEmpty &&
        _phoneNumber.isNotEmpty &&
        _address.isNotEmpty &&
        _selectedCourier != null &&
        _selectedPaymentMethod != null;
  }

  /// Ongkir
  // int get shippingCost => _selectedCourier?.call() ?? 0;

  /// =========================
  /// API SIMPAN PEMBAYARAN
  /// =========================

  /// =========================
  /// RESET FORM
  /// =========================
  void reset() {
    _customerName = '';
    _phoneNumber = '';
    _address = '';
    _selectedCourier = null;
    _selectedPaymentMethod = null;
    notifyListeners();
  }

  Future<bool> simpanPembayaran(
    String name,
    String address,
    String phone,
    int subtotal,
    int total,
    List<Map<String, dynamic>> details,
  ) async {
    try {
      final storage = FlutterSecureStorage();
      final token = await storage.read(key: "token");
      final body = {
        "recipient_name": name,
        "recipient_address": address,
        "recipient_phone": phone,
        "subtotal": subtotal,
        "total_amount": total,
        "details": details,
      };

      final response = await http.post(
        Uri.parse('${Env.baseUrl}/transactions'), // ganti endpoint sesuai API
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer ${token}',
        },
        body: jsonEncode(body),
      );
      print(response.statusCode);
      print(response.body);
      print(jsonEncode(body));
      if (response.statusCode == 201) {
        print("Transaksi Success");
        return true;
      } else {
        print("Transaction failed");
        return false;
      }
    } catch (e) {
      print(e);
      return false;
    }
  }
}
