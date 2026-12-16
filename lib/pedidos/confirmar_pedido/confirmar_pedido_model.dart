import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'confirmar_pedido_widget.dart' show ConfirmarPedidoWidget;
import 'package:flutter/material.dart';

class ConfirmarPedidoModel extends FlutterFlowModel<ConfirmarPedidoWidget> {
  ///  Local state fields for this page.

  int cantidad = 1;

  String tipoEntrega = 'local';

  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for DropDown widget.
  String? dropDownValue;
  FormFieldController<String>? dropDownValueController;
  // State field(s) for DireccionInput widget.
  FocusNode? direccionInputFocusNode;
  TextEditingController? direccionInputTextController;
  String? Function(BuildContext, String?)?
      direccionInputTextControllerValidator;
  String? _direccionInputTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Ubicación requerida';
    }

    return null;
  }

  // Stores action output result for [Backend Call - Insert Row] action in Button widget.
  OrdersRow? pedidoCreado;
  // Stores action output result for [Custom Action - guardarItemsPedido] action in Button widget.
  bool? itemsGuardados;

  @override
  void initState(BuildContext context) {
    direccionInputTextControllerValidator =
        _direccionInputTextControllerValidator;
  }

  @override
  void dispose() {
    direccionInputFocusNode?.dispose();
    direccionInputTextController?.dispose();
  }
}
