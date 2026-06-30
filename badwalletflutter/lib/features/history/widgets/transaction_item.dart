import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import '../../../models/transaction.dart';

class TransactionItem extends StatelessWidget {
  final Transaction transaction;

  const TransactionItem({super.key, required this.transaction});

  @override
  Widget build(BuildContext context) {
    final isIncoming = transaction.isIncoming;
    final icon = _getIcon();
    final color = _getColor();
    final amountText = (isIncoming ? '+' : '-') +
        NumberFormat.currency(
          symbol: '',
          decimalDigits: 0,
        ).format(transaction.amount);

    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(icon, color: color),
      ),
      title: Text(
        _getTitle(),
        style: GoogleFonts.poppins(
          fontSize: 16,
          fontWeight: FontWeight.w500,
        ),
      ),
      subtitle: Text(
        _getSubtitle(),
        style: GoogleFonts.poppins(
          fontSize: 12,
          color: Colors.grey[600],
        ),
      ),
      trailing: Text(
        amountText,
        style: GoogleFonts.poppins(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: isIncoming ? Colors.green : Colors.red,
        ),
      ),
    );
  }

  IconData _getIcon() {
    if (transaction.isDeposit) return Icons.arrow_downward;
    if (transaction.isWithdrawal) return Icons.arrow_upward;
    if (transaction.isTransfer) return Icons.swap_horiz;
    return Icons.receipt;
  }

  Color _getColor() {
    if (transaction.isIncoming) return Colors.green;
    if (transaction.isWithdrawal) return Colors.red;
    if (transaction.isTransfer) return Colors.orange;
    return Colors.blue;
  }

  String _getTitle() {
    if (transaction.isDeposit) return 'Dépôt';
    if (transaction.isWithdrawal) return 'Retrait';
    if (transaction.isTransfer) {
      if (transaction.receiverPhone != null) {
        return 'Transfert reçu';
      }
      return 'Transfert envoyé';
    }
    return 'Paiement';
  }

  String _getSubtitle() {
    final date = DateFormat('dd/MM/yyyy HH:mm').format(
      DateTime.parse(transaction.createdAt),
    );
    if (transaction.description.isNotEmpty) {
      return '$date • ${transaction.description}';
    }
    return date;
  }
}