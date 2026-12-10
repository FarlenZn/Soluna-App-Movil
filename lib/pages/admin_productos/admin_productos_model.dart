import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'admin_productos_widget.dart' show AdminProductosWidget;
import 'dart:async';
import 'package:flutter/material.dart';

class AdminProductosModel extends FlutterFlowModel<AdminProductosWidget> {
  ///  State fields for stateful widgets in this page.

  Completer<List<ProductsRow>>? requestCompleter;
  // Stores action output result for [Backend Call - Insert Row] action in Button widget.
  ProductsRow? nuevoProducto;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}

  /// Additional helper methods.
  Future waitForRequestCompleted({
    double minWait = 0,
    double maxWait = double.infinity,
  }) async {
    final stopwatch = Stopwatch()..start();
    while (true) {
      await Future.delayed(Duration(milliseconds: 50));
      final timeElapsed = stopwatch.elapsedMilliseconds;
      final requestComplete = requestCompleter?.isCompleted ?? false;
      if (timeElapsed > maxWait || (requestComplete && timeElapsed > minWait)) {
        break;
      }
    }
  }
}
