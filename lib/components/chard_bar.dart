import 'package:flutter/material.dart';

class ChardBar extends StatelessWidget {
  new({
    required this.label,
    required this.porcentage,
    required this.value,
    super.key,
  });
  final int porcentage;
  final double value;
  final String label;
  @override
  Widget build(BuildContext context) {
    final int fillFlex = porcentage.toInt();
    final int emptyFlex = 100 - fillFlex;

    return Stack(
        alignment: .center,
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                FittedBox(child: Text("R\$ ${value.toStringAsFixed(2)}", style: TextStyle(
                  fontWeight: .w700,
                ),)),
                // Parte de cima (espaço vazio da barra)
                if (emptyFlex > 0)
                  Expanded(
                  flex: emptyFlex,
                  child: Container(
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.primary
                          .withValues(alpha: 0.1),
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(6),
                        topRight: Radius.circular(6),
                      ),
                    ),
                  ),
                ),
                // Parte de baixo (preenchimento da barra)
                if (fillFlex > 0)
                  Expanded(
                  flex: fillFlex,
                  child: Container(
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.primary,
                      borderRadius: const BorderRadius.only(
                        bottomLeft: Radius.circular(6),
                        bottomRight: Radius.circular(6),
                      ),
                    ),
                  ),
                ),
                FittedBox(child: Text(label, maxLines: 1, overflow: .ellipsis,)),
              ],
            ),
          ),
          Text("$porcentage%", style: TextStyle(
            fontWeight: .bold,
            fontSize: 16
            
          ),
          maxLines: 1,
          overflow: .ellipsis,
          ),
        ],
    );
  }
}
