import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'confirmar_pedido_widget.dart' show ConfirmarPedidoWidget;
import 'package:flutter/material.dart';

class ConfirmarPedidoModel extends FlutterFlowModel<ConfirmarPedidoWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for DireccionInput widget.
  FocusNode? direccionInputFocusNode;
  TextEditingController? direccionInputTextController;
  String? Function(BuildContext, String?)?
      direccionInputTextControllerValidator;
  // Stores action output result for [Backend Call - Insert Row] action in Button widget.
  OrdersRow? pedidoCreado;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    direccionInputFocusNode?.dispose();
    direccionInputTextController?.dispose();
  }
}
