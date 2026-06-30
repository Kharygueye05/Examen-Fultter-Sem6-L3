import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/invoice.dart';

class PaymentService {
  static const String baseUrl = 'http://localhost:8081/api/invoices';
  static const String proxyUrl = 'http://localhost:8082/api/wallets/external/factures';

  Future<List<Invoice>> getUnpaidInvoices(String walletCode) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/unpaid/$walletCode'),
      );

      if (response.statusCode == 200) {
        final List data = jsonDecode(response.body);
        return data.map((json) => Invoice.fromJson(json)).toList();
      } else {
        throw Exception('Impossible de récupérer les factures');
      }
    } catch (e) {
      throw Exception('Erreur de connexion: $e');
    }
  }

  Future<List<Invoice>> getUnpaidInvoicesByProvider(String walletCode, String provider) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/unpaid/$walletCode/$provider'),
      );

      if (response.statusCode == 200) {
        final List data = jsonDecode(response.body);
        return data.map((json) => Invoice.fromJson(json)).toList();
      } else {
        throw Exception('Impossible de récupérer les factures');
      }
    } catch (e) {
      throw Exception('Erreur de connexion: $e');
    }
  }

  Future<List<Invoice>> getInvoicesByPeriod(String walletCode, String debut, String fin) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/unpaid/$walletCode/period?debut=$debut&fin=$fin'),
      );

      if (response.statusCode == 200) {
        final List data = jsonDecode(response.body);
        return data.map((json) => Invoice.fromJson(json)).toList();
      } else {
        throw Exception('Impossible de récupérer les factures');
      }
    } catch (e) {
      throw Exception('Erreur de connexion: $e');
    }
  }
}