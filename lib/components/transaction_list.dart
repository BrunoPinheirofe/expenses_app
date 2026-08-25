import 'package:expenses_app/models/transaction.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class TransactionsList extends StatelessWidget {
  const new({required this.transactions, super.key, required this.onDelete});
  final List<Transaction> transactions;

  final void Function(String id) onDelete;
  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListView.builder(
          itemCount: transactions.length,
          itemBuilder: (BuildContext context, int index) {
            return Row(
              mainAxisAlignment: .spaceBetween,
              children: [
                Container(
                  margin: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                  padding: EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Theme.of(context).primaryColor,
                    borderRadius: .circular(10),

                    border: Border.all(
                      color: Theme.of(context).primaryColor,
                      width: 2,
                    ),
                  ),
                  child: Text(
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                      color: Theme.of(context).secondaryHeaderColor,
                    ),
                    'R\$ ${transactions[index].value.toStringAsFixed(2).replaceAll('.', ',')}',
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: .start,

                    children: [
                      Text(
                        transactions[index].title,
                        style: TextStyle(fontWeight: .bold, fontSize: 16),
                      ),
                      Text(
                        DateFormat.yMMMEd().format(transactions[index].date),
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.black54,
                          fontWeight: .bold,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: () {
                    onDelete(transactions[index].id);
                  },
                  icon: Icon(Icons.delete, color: Colors.redAccent),
                ),
              ],
            );
          },
        ),
      );
  }
}
