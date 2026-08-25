import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class TransactionForm extends StatefulWidget {
  const new({super.key, required this.onSave});
  final void Function(String title, double value, DateTime date) onSave;

  @override
  State<TransactionForm> createState() => _TransactionFormState();
}

class _TransactionFormState extends State<TransactionForm> {
  final _titleController = TextEditingController();
  final _valueController = TextEditingController();
  DateTime _date = DateTime.now();
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    void _onSubmit() {
      var text = _titleController.text;
      var value =
          double.tryParse(_valueController.text.replaceAll(',', '.')) ?? 0.0;
      if (text.isEmpty || value < 0) {
        return;
      }
      DateTime date = _date;
      widget.onSave(text, value, date);
    }

    void _showDatePicker() {
      showDatePicker(
        context: context,
        firstDate: DateTime(1999),
        lastDate: DateTime.now(),
      ).then((value) {
        if (value == null) {
          return;
        }
        setState(() {
        _date = value;
          
        });
      });
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: .min,
          children: [
            Text(
              'Cadastrar nova transação',
              style: TextStyle(fontSize: 24, fontWeight: .bold),
            ),
            Divider(height: 20),
            TextFormField(
              controller: _titleController,
              decoration: InputDecoration(label: Text('Titulo')),
            ),
            Row(
              children: [
                Expanded(
                  flex: 2,
                  child: TextFormField(
                    controller: _valueController,
                    decoration: InputDecoration(label: Text('Valor R\$')),
                    keyboardType: TextInputType.number,
                  ),
                ),
                SizedBox(width: 10),

                Expanded(
                  child: GestureDetector(
                    onTap: _showDatePicker,
                    child: Text(
                      DateFormat('dd/MM/y').format(_date),
                      textAlign: .end,
                      style: TextStyle(
                        fontSize: 20
                      ),
                    ),
                  ),
                ),
              ],
            ),
            // DatePickerDialog(firstDate: DateTime.now(), lastDate: DateTime.now().subtract(Duration(days: 7)),),

            SizedBox(height: 10),
            Row(
              mainAxisAlignment: .end,
              children: [
                FilledButton(
                  onPressed: _onSubmit,
                  child: Row(
                    mainAxisSize: .min,
                    mainAxisAlignment: .end,
                    children: [
                      Text('Salvar'),
                      SizedBox(width: 10),
                      Icon(Icons.save),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
