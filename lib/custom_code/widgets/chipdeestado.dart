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

class Chipdeestado extends StatefulWidget {
  const Chipdeestado({
    super.key,
    this.width,
    this.height,
    this.estado,
  });

  final double? width;
  final double? height;
  final String? estado;

  @override
  State<Chipdeestado> createState() => _ChipdeestadoState();
}

class _ChipdeestadoState extends State<Chipdeestado> {
  @override
  Widget build(BuildContext context) {
    final estado = widget.estado ?? '';
    Color fondo;
    switch (estado.toLowerCase()) {
      case 'entregado':
        fondo = const Color(0xFF2E7D32);
        break;
      case 'preparando':
        fondo = const Color(0xFFF9A825);
        break;
      default:
        fondo = const Color(0xFF1F4E3A);
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: fondo,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        estado,
        style: const TextStyle(color: Colors.white, fontSize: 12),
      ),
    );
  }
}
