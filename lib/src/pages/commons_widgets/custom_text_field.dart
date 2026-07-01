import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CustomTextField extends StatefulWidget {
  final IconData icon;
  final String label;
  final bool isSecret;
  final List<TextInputFormatter>? inputFormatters;
  final bool readOnly;
  final String? initialValue;


    const CustomTextField({
      super.key,
      required this.icon,
      required this.label,
      this.isSecret = false,
      this.inputFormatters, 
      this.readOnly = false,
      this.initialValue,
  });

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  bool isObscureText = false;

  @override
  void initState() {
    super.initState();
    isObscureText = widget.isSecret;
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: TextFormField(
        readOnly: widget.readOnly,
        inputFormatters: widget.inputFormatters,
        initialValue: widget.initialValue,
        obscureText: isObscureText,
        decoration: InputDecoration(
          prefixIcon: Icon(widget.icon),
          suffixIcon: widget.isSecret ? IconButton(
            onPressed: () {
              setState(() {
                isObscureText = !isObscureText;
              });
            },
            icon: Icon(isObscureText ? Icons.visibility : Icons.visibility_off),
          ): null,
          labelText: widget.label,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(18)),
          isDense: true,
        ),
      ),
    );
  }
}
