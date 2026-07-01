import 'package:flutter/material.dart';
import 'package:greengrocer/src/config/custom_colors.dart';

class QuantityWidget extends StatelessWidget {
  final int value;
  final String suffixText;
  final Function(int quantity) result;
  final bool isRemovable;

  const QuantityWidget({super.key, required this.value, required this.suffixText, required this.result, this.isRemovable = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(50),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade300,
            blurRadius: 3,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _QuantityButton(
            icon: !isRemovable || value > 1 ? Icons.remove : Icons.delete_forever,
            color: !isRemovable || value > 1 ? Colors.grey : Colors.red.shade400,
            onTap: () {
            if (value == 1 && !isRemovable) {
              isRemovable ? result(0) : null;
              return;
            }
            int resultCount = value - 1;
            result(resultCount);
          },
          ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 6),
              child: Text('$value$suffixText', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),),
            ),
          _QuantityButton(icon: Icons.add, onTap: () {
            if (value == 99) {
              return;
            }
            int resultCount = value + 1;
            result(resultCount);
          }, color: CustomColors.customSwatchColor,)
        ],
      ),
    );
  }
}
class _QuantityButton extends StatelessWidget {
  final Color color;
  final IconData icon;
  final VoidCallback onTap;

  const _QuantityButton({
    required this.color,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      child: InkWell(
        borderRadius: BorderRadius.circular(50),
        onTap: onTap,
        child: Ink(
          height: 50,
          width: 50,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: color,
          ),
          child: Icon(
            icon,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}