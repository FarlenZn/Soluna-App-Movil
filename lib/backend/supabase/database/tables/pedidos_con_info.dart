import '../database.dart';

class PedidosConInfoTable extends SupabaseTable<PedidosConInfoRow> {
  @override
  String get tableName => 'pedidos_con_info';

  @override
  PedidosConInfoRow createRow(Map<String, dynamic> data) =>
      PedidosConInfoRow(data);
}

class PedidosConInfoRow extends SupabaseDataRow {
  PedidosConInfoRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => PedidosConInfoTable();

  int? get id => getField<int>('id');
  set id(int? value) => setField<int>('id', value);

  String? get userId => getField<String>('user_id');
  set userId(String? value) => setField<String>('user_id', value);

  int? get total => getField<int>('total');
  set total(int? value) => setField<int>('total', value);

  String? get status => getField<String>('status');
  set status(String? value) => setField<String>('status', value);

  DateTime? get createdAt => getField<DateTime>('created_at');
  set createdAt(DateTime? value) => setField<DateTime>('created_at', value);

  String? get nombreProducto => getField<String>('nombre_producto');
  set nombreProducto(String? value) =>
      setField<String>('nombre_producto', value);

  String? get imagenPizza => getField<String>('imagen_pizza');
  set imagenPizza(String? value) => setField<String>('imagen_pizza', value);
}
