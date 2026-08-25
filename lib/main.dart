import 'dart:math';

import 'package:expenses_app/components/chard.dart';
import 'package:expenses_app/components/transaction_form.dart';
import 'package:expenses_app/components/transaction_list.dart';
import 'package:expenses_app/models/transaction.dart';
import 'package:expenses_app/themes/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';

const defaultLocale = 'pt_BR';

Future<void> main() async {
  await initializeDateFormatting(defaultLocale, null);
  runApp(ExpensesApp());
}

class ExpensesApp extends StatelessWidget {
  const ExpensesApp({super.key});

  @override
  Widget build(BuildContext context) {
    Intl.defaultLocale = defaultLocale;
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.light,
      title: "t",
      home: HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const new({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<Transaction> _transactions =
      [
        Transaction(
          id: 't1',
          title: 'Pizza',
          value: 45,
          date: DateTime.parse('2026-08-22'),
        ),
        Transaction(
          id: 't2',
          title: 'Conta de Luz',
          value: 200,
          date: DateTime.parse('2026-08-17'),
        ),
        Transaction(
          id: 't4',
          title: 'Compra de tenis novo',
          value: 200,
          date: DateTime.parse('2026-08-18'),
        ),
        Transaction(id: 't1', title: 'Pizza', value: 45, date: DateTime.now()),
        Transaction(
          id: 't5',
          title: 'Conta de Luz',
          value: 200,
          date: DateTime.parse('2026-08-18'),
        ),
        Transaction(
          id: 't6',
          title: 'Compra de tenis novo',
          value: 200,
          date: DateTime.now(),
        ),
        Transaction(
          id: 't7',
          title: 'Pizza',
          value: 45,
          date: DateTime.parse('2026-08-20'),
        ),
      ]..sort((p, e) {
        return p.date.compareTo(e.date);
      });

  List<Transaction> get _recentTransections {
    return _transactions
        .where(
          (t) => t.date.isAfter(DateTime.now().subtract(Duration(days: 7))),
        )
        .toList();
  }

  void _onShowModal(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      isDismissible: true,
      builder: (_) {
        return Padding(
          padding: EdgeInsetsGeometry.only(
            top: 10,
            bottom: MediaQuery.viewInsetsOf(context).bottom,
          ),
          child: TransactionForm(onSave: _saveTransaction),
        );
      },
    );
  }

  void _saveTransaction(String title, double value, DateTime date) {
    Transaction newTransaction = Transaction(
      id: Random().nextDouble().toString(),
      title: title,
      value: value,
      date: date,
    );

    setState(() {
      _transactions.add(newTransaction);
    });
    Navigator.pop(context);
  }

  void _onDelete(String id) {
    setState(() {
      _transactions.removeWhere((t)=>t.id==id);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Finanças da semana",
          style: TextStyle(fontWeight: FontWeight(700), fontSize: 24, color: Theme.of(context).secondaryHeaderColor),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            iconSize: 30,
            onPressed: () => _onShowModal(context),
            icon: Icon(Icons.add, color: Theme.of(context).secondaryHeaderColor,),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _onShowModal(context),
        child: Icon(Icons.add),
      ),
      floatingActionButtonLocation: .endFloat,
      body: Column(
        crossAxisAlignment: .stretch,
        children: <Widget>[
          Chard(recentTransactions: _recentTransections,),
          _recentTransections.isEmpty
              ? Expanded(
                  child: Column(
                    children: [
                      SizedBox(height: 100),
                      Padding(
                        padding: const EdgeInsets.all(24.0),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(15),
                          child: Image.asset(
                            'assets/images/cat_money.gif',
                            fit: .fitWidth,
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 30,vertical: 5),
                        child: Text(
                          'Sem Transações Cadastradas',
                          style: TextStyle(fontSize: 20, fontWeight: .bold),
                        ),
                      ),
                    ],
                  ),
                )
              : Expanded(
                  child: TransactionsList(
                    transactions: _recentTransections,
                    onDelete: _onDelete,
                  ),
                ),
        ],
      ),
    );
  }
}
