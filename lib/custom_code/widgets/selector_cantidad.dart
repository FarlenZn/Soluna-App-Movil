// Automatic FlutterFlow imports
import '/backend/schema/structs/index.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/widgets/index.dart'; // Imports other custom widgets
import '/custom_code/actions/index.dart'; // Imports custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart' hide RepeatMode;
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

class SelectorCantidad extends StatefulWidget {
  const SelectorCantidad({
    super.key,
    this.width,
    this.height,
    required this.valorInicial,
    required this.maximo,
    required this.onCambio,
  });

  final double? width;
  final double? height;
  final int valorInicial;
  final int maximo;
  final Future Function(int nuevaCantidad) onCambio;

  @override
  State<SelectorCantidad> createState() => _SelectorCantidadState();
}

class _SelectorCantidadState extends State<SelectorCantidad> {
  late int _cantidad;

  @override
  void initState() {
    super.initState();
    _cantidad = widget.valorInicial < 1 ? 1 : widget.valorInicial;
  }

  void _cambiar(int delta) {
    final nueva = _cantidad + delta;
    if (nueva < 1 || nueva > widget.maximo) return;
    setState(() => _cantidad = nueva);
    widget.onCambio(nueva);
  }

  @override
  Widget build(BuildContext context) {
    const verde = Color(0xFF1F4E3A);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
          onPressed: () => _cambiar(-1),
          icon: const Icon(Icons.remove_circle_outline, color: verde),
        ),
        Text('$_cantidad',
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        IconButton(
          onPressed: () => _cambiar(1),
          icon: const Icon(Icons.add_circle_outline, color: verde),
        ),
      ],
    );
  }
}
