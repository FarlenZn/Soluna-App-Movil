// Automatic FlutterFlow imports
import '/backend/schema/structs/index.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/actions/index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart' hide RepeatMode;
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

Future<bool> guardarItemsPedido(
  int orderId,
  List<ItemCarritoStruct> carrito,
) async {
  try {
    final filas = <Map<String, dynamic>>[];
    for (final i in carrito) {
      // Obtener el product_id real desde product_options
      final opt = await SupaFlow.client
          .from('product_options')
          .select('product_id')
          .eq('id', i.optionId)
          .maybeSingle();

      filas.add({
        'order_id': orderId,
        'product_id': opt?['product_id'] ?? i.optionId,
        'option_id': i.optionId,
        'product_name': i.productName,
        'option_name': i.optionName,
        'quantity': i.quantity,
        'unit_price': i.unitPrice,
        'subtotal': i.unitPrice * i.quantity,
      });
    }

    await SupaFlow.client.from('order_items').insert(filas);
    return true;
  } catch (e) {
    return false;
  }
}
