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

// Set your action name, define your arguments and return parameter,
// and then add the boilerplate code using the `</>` button on the right!
import '/app_state.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

Future<String> repetirPedido(int orderId) async {
  final client = Supabase.instance.client;
  final items =
      await client.from('order_items').select().eq('order_id', orderId);
  final noDisp = <String>[];
  var agregados = 0;
  for (final row in items) {
    final optId = row['option_id'];
    final prodId = row['product_id'];
    final nombre = (row['product_name'] ?? '').toString();
    if (optId == null || prodId == null) {
      noDisp.add(nombre);
      continue;
    }
    final opt = await client
        .from('product_options')
        .select()
        .eq('id', optId)
        .maybeSingle();
    final prod =
        await client.from('products').select().eq('id', prodId).maybeSingle();
    final ok = opt != null &&
        prod != null &&
        opt['is_available'] == true &&
        prod['is_available'] == true &&
        prod['is_active'] == true;
    if (!ok) {
      noDisp.add(nombre);
      continue;
    }
    final nombreOpcion = (row['option_name'] ?? '').toString();
    final descripcion = (prod['description'] ?? '').toString();
    final imagen = (prod['image_url'] ?? '').toString();
    final cantidad = (row['quantity'] as int?) ?? 1;
    FFAppState().addToCarrito(ItemCarritoStruct(
        optionId: optId as int,
        productName: nombre,
        optionName: nombreOpcion,
        unitPrice: opt['price'] as int,
        quantity: cantidad,
        extraIds: [],
        extrasTotal: 0,
        productDescription: descripcion,
        imageUrl: imagen));
    agregados++;
  }
  if (noDisp.isEmpty) {
    return 'Se agregaron $agregados productos al carrito';
  }
  return 'Se agregaron $agregados. No disponibles: ${noDisp.join(', ')}';
}
