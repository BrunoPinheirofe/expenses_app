import 'package:expenses_app/components/chard_bar.dart';
import 'package:expenses_app/models/transaction.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class Chard extends StatelessWidget {
  const new({required this.recentTransactions, super.key});
  final List<Transaction> recentTransactions;

  List<Map<String, Object>> get grupedTransactions {
    final double totalTransactionsWeek = recentTransactions.fold<double>(
      0,
      (p, t) => p + t.value,
    );
    return List.generate(7, (index) {
      DateTime weekDay = DateTime.now().subtract(Duration(days: index));
      var transactionsDay = recentTransactions
          .where((t) {
            return t.date.day == weekDay.day &&
                t.date.month == weekDay.month &&
                t.date.year == weekDay.year;
          })
          .map((t) => t.value)
          .toList();
      var sumDay = transactionsDay.fold<double>(
        0,
        (prev, element) => prev + element,
      );

      return {
        'day': DateFormat.E().format(weekDay).toUpperCase(),
        'value': sumDay,
        'porcent': totalTransactionsWeek == 0
            ? 0.0
            : sumDay / totalTransactionsWeek * 100,
      };
    });
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 150,
      child: Card(
        child: Row(
          textDirection: .rtl,
          mainAxisAlignment: MainAxisAlignment.center,
          children: grupedTransactions.map((t) {
            final int porcentage = (t['porcent'] as double).toInt();
            final String day = t['day'].toString();
            final double value = t['value'] as double;
           

            return Expanded(
              child: ChardBar(label: day, porcentage: porcentage, value: value),
            );
          }).toList(),
        ),
      ),
    );
  }
}
