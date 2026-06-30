import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/wallet.dart';
import '../models/transaction.dart';

class WalletService {
  static const String baseUrl = 'http://localhost:8082/api/wallets';
  String _formatPhone(String phone) {
    String cleaned = phone.replaceAll(RegExp(r'[^0-9]'), '');
    if (cleaned.isEmpty) return phone;
    if (cleaned.startsWith('221') && cleaned.length == 12) {
      return '+$cleaned';
    }
    if (cleaned.length == 9) {
      return '+221$cleaned';
    }
    if (!phone.startsWith('+')) {
      return '+221$cleaned';
    }
    return phone;
  }

  Future<Wallet> getWalletByPhone(String phoneNumber) async {
    try {
      final formattedPhone = _formatPhone(phoneNumber);
      final response = await http.get(
        Uri.parse('$baseUrl/$formattedPhone'),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return Wallet.fromJson(data);
      } else {
        throw Exception('Portefeuille non trouvé');
      }
    } catch (e) {
      throw Exception('Erreur de connexion: $e');
    }
  }

  Future<double> getBalance(String phoneNumber) async {
    try {
      final formattedPhone = _formatPhone(phoneNumber);
      final response = await http.get(
        Uri.parse('$baseUrl/$formattedPhone/balance'),
      );

      if (response.statusCode == 200) {
        return double.parse(response.body);
      } else {
        throw Exception('Impossible de récupérer le solde');
      }
    } catch (e) {
      throw Exception('Erreur de connexion: $e');
    }
  }

  Future<List<Transaction>> getTransactions(String phoneNumber) async {
    try {
      final formattedPhone = _formatPhone(phoneNumber);
      final response = await http.get(
        Uri.parse('$baseUrl/$formattedPhone/transactions'),
      );

      if (response.statusCode == 200) {
        final List data = jsonDecode(response.body);
        return data.map((json) => Transaction.fromJson(json)).toList();
      } else {
        throw Exception('Impossible de récupérer les transactions');
      }
    } catch (e) {
      throw Exception('Erreur de connexion: $e');
    }
  }

  Future<Transaction> transfer(String senderPhone, String receiverPhone, double amount) async {
    try {
      final formattedSender = _formatPhone(senderPhone);
      final formattedReceiver = _formatPhone(receiverPhone);
      
      final response = await http.post(
        Uri.parse('$baseUrl/transfer'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'senderPhone': formattedSender,
          'receiverPhone': formattedReceiver,
          'amount': amount,
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return Transaction.fromJson(data);
      } else {
        final error = jsonDecode(response.body);
        throw Exception(error['message'] ?? 'Erreur lors du transfert');
      }
    } catch (e) {
      throw Exception('Erreur de connexion: $e');
    }
  }
}