import 'package:flutter/material.dart';
import '../services/wallet_service.dart';
import '../services/payment_service.dart';
import '../models/wallet.dart';
import '../models/transaction.dart';
import '../models/invoice.dart';

class WalletProvider extends ChangeNotifier {
  final WalletService _walletService = WalletService();
  final PaymentService _paymentService = PaymentService();

  String _phoneNumber = '';
  Wallet? _wallet;
  double _balance = 0;
  List<Transaction> _transactions = [];
  List<Invoice> _invoices = [];
  bool _isLoading = false;
  String _error = '';

  // Getters
  String get phoneNumber => _phoneNumber;
  Wallet? get wallet => _wallet;
  double get balance => _balance;
  List<Transaction> get transactions => _transactions;
  List<Invoice> get invoices => _invoices;
  bool get isLoading => _isLoading;
  String get error => _error;

  void setPhoneNumber(String phone) {
    _phoneNumber = phone;
    notifyListeners();
  }

  Future<void> loadBalance() async {
    if (_phoneNumber.isEmpty) return;
    
    _isLoading = true;
    _error = '';
    notifyListeners();

    try {
      _balance = await _walletService.getBalance(_phoneNumber);
      _wallet = await _walletService.getWalletByPhone(_phoneNumber);
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loadTransactions() async {
    if (_phoneNumber.isEmpty) return;

    _isLoading = true;
    _error = '';
    notifyListeners();

    try {
      _transactions = await _walletService.getTransactions(_phoneNumber);
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loadInvoices() async {
    if (_wallet == null) return;

    _isLoading = true;
    _error = '';
    notifyListeners();

    try {
      _invoices = await _paymentService.getUnpaidInvoices(_wallet!.code);
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> transfer(String receiverPhone, double amount) async {
    if (_phoneNumber.isEmpty) {
      throw Exception('Numéro de téléphone non défini');
    }

    _isLoading = true;
    _error = '';
    notifyListeners();

    try {
      await _walletService.transfer(_phoneNumber, receiverPhone, amount);
      await loadBalance();
      await loadTransactions();
    } catch (e) {
      _error = e.toString();
      rethrow;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}