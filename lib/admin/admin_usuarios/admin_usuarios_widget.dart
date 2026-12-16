import '/backend/supabase/supabase.dart';
import '/components/usuario_item_widget.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'admin_usuarios_model.dart';
export 'admin_usuarios_model.dart';

class AdminUsuariosWidget extends StatefulWidget {
  const AdminUsuariosWidget({super.key});

  static String routeName = 'AdminUsuarios';
  static String routePath = '/adminUsuarios';

  @override
  State<AdminUsuariosWidget> createState() => _AdminUsuariosWidgetState();
}

class _AdminUsuariosWidgetState extends State<AdminUsuariosWidget>
    with TickerProviderStateMixin {
  late AdminUsuariosModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => AdminUsuariosModel());

    _model.tabBarController = TabController(
      vsync: this,
      length: 4,
      initialIndex: 0,
    )
      ..addListener(() => safeSetState(() {}))
      ..addListener(() async {
        if (_model.tabBarController!.indexIsChanging) {
          return;
        }

        if (_model.tabBarCurrentIndex == 0) {
          _model.filtroRol = 'todos';
          safeSetState(() {});
        } else {
          if (_model.tabBarCurrentIndex == 1) {
            _model.filtroRol = 'cliente';
            safeSetState(() {});
          } else {
            if (_model.tabBarCurrentIndex == 2) {
              _model.filtroRol = 'admin';
              safeSetState(() {});
            } else {
              _model.filtroRol = 'trabajador';
              safeSetState(() {});
            }
          }
        }
      });
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<ProfilesRow>>(
      future: ProfilesTable().queryRows(
        queryFn: (q) => q,
      ),
      builder: (context, snapshot) {
        // Customize what your widget looks like when it's loading.
        if (!snapshot.hasData) {
          return Scaffold(
            backgroundColor: Colors.white,
            body: Center(
              child: SizedBox(
                width: 50.0,
                height: 50.0,
                child: CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(
                    FlutterFlowTheme.of(context).primary,
                  ),
                ),
              ),
            ),
          );
        }
        List<ProfilesRow> adminUsuariosProfilesRowList = snapshot.data!;

        return GestureDetector(
          onTap: () {
            FocusScope.of(context).unfocus();
            FocusManager.instance.primaryFocus?.unfocus();
          },
          child: Scaffold(
            key: scaffoldKey,
            backgroundColor: Colors.white,
            body: Column(
              mainAxisSize: MainAxisSize.max,
              children: [
                Expanded(
                  child: Container(
                    width: double.infinity,
                    height: double.infinity,
                    child: Stack(
                      children: [
                        Container(
                          width: 432.86,
                          height: 153.7,
                          decoration: BoxDecoration(),
                          child: Row(
                            mainAxisSize: MainAxisSize.max,
                            children: [
                              Expanded(
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(8.0),
                                  child: Image.asset(
                                    'assets/images/SolunaF1.png',
                                    width: double.infinity,
                                    height: double.infinity,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          width: double.infinity,
                          height: double.infinity,
                          decoration: BoxDecoration(),
                          child: Column(
                            mainAxisSize: MainAxisSize.max,
                            mainAxisAlignment:
                                (FFMainAxisAlignment.center).flutterValue,
                            children: [
                              Container(
                                width: 416.4,
                                height: 542.89,
                                decoration: BoxDecoration(
                                  color: Color(0xFFFFFEFE),
                                ),
                                child: Column(
                                  mainAxisSize: MainAxisSize.max,
                                  children: [
                                    Expanded(
                                      child: Column(
                                        children: [
                                          Align(
                                            alignment: Alignment(0.0, 0),
                                            child: TabBar(
                                              isScrollable: true,
                                              labelColor: Color(0xFF819C81),
                                              unselectedLabelColor:
                                                  Color(0xFF929EA7),
                                              labelStyle: FlutterFlowTheme.of(
                                                      context)
                                                  .titleMedium
                                                  .override(
                                                    font:
                                                        GoogleFonts.interTight(
                                                      fontWeight:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .titleMedium
                                                              .fontWeight,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .titleMedium
                                                              .fontStyle,
                                                    ),
                                                    fontSize: 16.0,
                                                    letterSpacing: 0.0,
                                                    fontWeight:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .titleMedium
                                                            .fontWeight,
                                                    fontStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .titleMedium
                                                            .fontStyle,
                                                  ),
                                              unselectedLabelStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .titleMedium
                                                      .override(
                                                        font: GoogleFonts
                                                            .interTight(
                                                          fontWeight:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .titleMedium
                                                                  .fontWeight,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .titleMedium
                                                                  .fontStyle,
                                                        ),
                                                        fontSize: 16.0,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .titleMedium
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .titleMedium
                                                                .fontStyle,
                                                      ),
                                              indicatorColor: Color(0xFF3A8D64),
                                              tabs: [
                                                Tab(
                                                  text: 'Todos',
                                                ),
                                                Tab(
                                                  text: 'Clientes',
                                                ),
                                                Tab(
                                                  text: 'Admins',
                                                ),
                                                Tab(
                                                  text: 'Trabadores',
                                                ),
                                              ],
                                              controller:
                                                  _model.tabBarController,
                                              onTap: (i) async {
                                                [
                                                  () async {},
                                                  () async {},
                                                  () async {},
                                                  () async {}
                                                ][i]();
                                              },
                                            ),
                                          ),
                                          Expanded(
                                            child: TabBarView(
                                              controller:
                                                  _model.tabBarController,
                                              children: [
                                                SingleChildScrollView(
                                                  child: Column(
                                                    mainAxisSize:
                                                        MainAxisSize.max,
                                                    children: [
                                                      Builder(
                                                        builder: (context) {
                                                          final usuarioActual =
                                                              adminUsuariosProfilesRowList
                                                                  .toList();

                                                          return ListView
                                                              .builder(
                                                            padding:
                                                                EdgeInsets.zero,
                                                            shrinkWrap: true,
                                                            scrollDirection:
                                                                Axis.vertical,
                                                            physics:
                                                                const AlwaysScrollableScrollPhysics(),
                                                            itemCount:
                                                                usuarioActual
                                                                    .length,
                                                            itemBuilder: (context,
                                                                usuarioActualIndex) {
                                                              final usuarioActualItem =
                                                                  usuarioActual[
                                                                      usuarioActualIndex];
                                                              return Visibility(
                                                                visible: (_model
                                                                            .filtroRol ==
                                                                        'todos') ||
                                                                    (usuarioActualItem
                                                                            .role ==
                                                                        _model
                                                                            .filtroRol),
                                                                child:
                                                                    Container(
                                                                  decoration:
                                                                      BoxDecoration(),
                                                                  child:
                                                                      UsuarioItemWidget(
                                                                    key: Key(
                                                                        'Keyplg_${usuarioActualIndex}_of_${usuarioActual.length}'),
                                                                    userId: valueOrDefault<
                                                                        String>(
                                                                      usuarioActualItem
                                                                          .id,
                                                                      '\'\'',
                                                                    ),
                                                                    userName:
                                                                        valueOrDefault<
                                                                            String>(
                                                                      usuarioActualItem
                                                                          .name,
                                                                      '\'\'',
                                                                    ),
                                                                    userEmail:
                                                                        valueOrDefault<
                                                                            String>(
                                                                      usuarioActualItem
                                                                          .email,
                                                                      '\'\'',
                                                                    ),
                                                                    userPhone:
                                                                        valueOrDefault<
                                                                            String>(
                                                                      usuarioActualItem
                                                                          .phone,
                                                                      '\'\'',
                                                                    ),
                                                                    userRole:
                                                                        usuarioActualItem
                                                                            .role!,
                                                                  ),
                                                                ),
                                                              );
                                                            },
                                                          );
                                                        },
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                SingleChildScrollView(
                                                  child: Column(
                                                    mainAxisSize:
                                                        MainAxisSize.max,
                                                    children: [
                                                      Builder(
                                                        builder: (context) {
                                                          final usuarioActual =
                                                              adminUsuariosProfilesRowList
                                                                  .toList();

                                                          return ListView
                                                              .builder(
                                                            padding:
                                                                EdgeInsets.zero,
                                                            shrinkWrap: true,
                                                            scrollDirection:
                                                                Axis.vertical,
                                                            physics:
                                                                const AlwaysScrollableScrollPhysics(),
                                                            itemCount:
                                                                usuarioActual
                                                                    .length,
                                                            itemBuilder: (context,
                                                                usuarioActualIndex) {
                                                              final usuarioActualItem =
                                                                  usuarioActual[
                                                                      usuarioActualIndex];
                                                              return Visibility(
                                                                visible: (_model
                                                                            .filtroRol ==
                                                                        'todos') ||
                                                                    (usuarioActualItem
                                                                            .role ==
                                                                        _model
                                                                            .filtroRol),
                                                                child:
                                                                    UsuarioItemWidget(
                                                                  key: Key(
                                                                      'Keyr5b_${usuarioActualIndex}_of_${usuarioActual.length}'),
                                                                  userId:
                                                                      valueOrDefault<
                                                                          String>(
                                                                    usuarioActualItem
                                                                        .id,
                                                                    '\'\'',
                                                                  ),
                                                                  userName:
                                                                      valueOrDefault<
                                                                          String>(
                                                                    usuarioActualItem
                                                                        .name,
                                                                    '\'\'',
                                                                  ),
                                                                  userEmail:
                                                                      valueOrDefault<
                                                                          String>(
                                                                    usuarioActualItem
                                                                        .email,
                                                                    '\'\'',
                                                                  ),
                                                                  userPhone:
                                                                      valueOrDefault<
                                                                          String>(
                                                                    usuarioActualItem
                                                                        .phone,
                                                                    '\'\'',
                                                                  ),
                                                                  userRole:
                                                                      usuarioActualItem
                                                                          .role!,
                                                                ),
                                                              );
                                                            },
                                                          );
                                                        },
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                SingleChildScrollView(
                                                  child: Column(
                                                    mainAxisSize:
                                                        MainAxisSize.max,
                                                    children: [
                                                      Builder(
                                                        builder: (context) {
                                                          final usuarioActual =
                                                              adminUsuariosProfilesRowList
                                                                  .toList();

                                                          return ListView
                                                              .builder(
                                                            padding:
                                                                EdgeInsets.zero,
                                                            shrinkWrap: true,
                                                            scrollDirection:
                                                                Axis.vertical,
                                                            physics:
                                                                const AlwaysScrollableScrollPhysics(),
                                                            itemCount:
                                                                usuarioActual
                                                                    .length,
                                                            itemBuilder: (context,
                                                                usuarioActualIndex) {
                                                              final usuarioActualItem =
                                                                  usuarioActual[
                                                                      usuarioActualIndex];
                                                              return Visibility(
                                                                visible: (_model
                                                                            .filtroRol ==
                                                                        'todos') ||
                                                                    (usuarioActualItem
                                                                            .role ==
                                                                        _model
                                                                            .filtroRol),
                                                                child:
                                                                    UsuarioItemWidget(
                                                                  key: Key(
                                                                      'Key2te_${usuarioActualIndex}_of_${usuarioActual.length}'),
                                                                  userId:
                                                                      valueOrDefault<
                                                                          String>(
                                                                    usuarioActualItem
                                                                        .id,
                                                                    '\'\'',
                                                                  ),
                                                                  userName:
                                                                      valueOrDefault<
                                                                          String>(
                                                                    usuarioActualItem
                                                                        .name,
                                                                    '\'\'',
                                                                  ),
                                                                  userEmail:
                                                                      valueOrDefault<
                                                                          String>(
                                                                    usuarioActualItem
                                                                        .email,
                                                                    '\'\'',
                                                                  ),
                                                                  userPhone:
                                                                      valueOrDefault<
                                                                          String>(
                                                                    usuarioActualItem
                                                                        .phone,
                                                                    '\'\'',
                                                                  ),
                                                                  userRole:
                                                                      usuarioActualItem
                                                                          .role!,
                                                                ),
                                                              );
                                                            },
                                                          );
                                                        },
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                SingleChildScrollView(
                                                  child: Column(
                                                    mainAxisSize:
                                                        MainAxisSize.max,
                                                    children: [
                                                      Builder(
                                                        builder: (context) {
                                                          final usuarioActual =
                                                              adminUsuariosProfilesRowList
                                                                  .toList();

                                                          return ListView
                                                              .builder(
                                                            padding:
                                                                EdgeInsets.zero,
                                                            shrinkWrap: true,
                                                            scrollDirection:
                                                                Axis.vertical,
                                                            physics:
                                                                const AlwaysScrollableScrollPhysics(),
                                                            itemCount:
                                                                usuarioActual
                                                                    .length,
                                                            itemBuilder: (context,
                                                                usuarioActualIndex) {
                                                              final usuarioActualItem =
                                                                  usuarioActual[
                                                                      usuarioActualIndex];
                                                              return Visibility(
                                                                visible: (_model
                                                                            .filtroRol ==
                                                                        'todos') ||
                                                                    (usuarioActualItem
                                                                            .role ==
                                                                        _model
                                                                            .filtroRol),
                                                                child:
                                                                    UsuarioItemWidget(
                                                                  key: Key(
                                                                      'Keyvfz_${usuarioActualIndex}_of_${usuarioActual.length}'),
                                                                  userId:
                                                                      valueOrDefault<
                                                                          String>(
                                                                    usuarioActualItem
                                                                        .id,
                                                                    '\'\'',
                                                                  ),
                                                                  userName:
                                                                      valueOrDefault<
                                                                          String>(
                                                                    usuarioActualItem
                                                                        .name,
                                                                    '\'\'',
                                                                  ),
                                                                  userEmail:
                                                                      valueOrDefault<
                                                                          String>(
                                                                    usuarioActualItem
                                                                        .email,
                                                                    '\'\'',
                                                                  ),
                                                                  userPhone:
                                                                      valueOrDefault<
                                                                          String>(
                                                                    usuarioActualItem
                                                                        .phone,
                                                                    '\'\'',
                                                                  ),
                                                                  userRole:
                                                                      usuarioActualItem
                                                                          .role!,
                                                                ),
                                                              );
                                                            },
                                                          );
                                                        },
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        Row(
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            Expanded(
                              child: Column(
                                mainAxisSize: MainAxisSize.max,
                                crossAxisAlignment:
                                    (FFCrossAxisAlignment.start).flutterValue,
                                textBaseline: TextBaseline.alphabetic,
                                children: [
                                  Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        0.0, 30.0, 0.0, 0.0),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.max,
                                      mainAxisAlignment:
                                          (FFMainAxisAlignment.start)
                                              .flutterValue,
                                      children: [
                                        Align(
                                          alignment:
                                              AlignmentDirectional(-1.0, -1.0),
                                          child: Padding(
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    22.0, 30.0, 0.0, 0.0),
                                            child: InkWell(
                                              splashColor: Colors.transparent,
                                              focusColor: Colors.transparent,
                                              hoverColor: Colors.transparent,
                                              highlightColor:
                                                  Colors.transparent,
                                              onTap: () async {
                                                context.safePop();
                                              },
                                              child: Icon(
                                                Icons.arrow_back,
                                                color: Colors.white,
                                                size: 30.0,
                                              ),
                                            ),
                                          ),
                                        ),
                                        Padding(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  10.0, 30.0, 0.0, 0.0),
                                          child: Text(
                                            'Administración de Usuarios',
                                            style: FlutterFlowTheme.of(context)
                                                .bodyMedium
                                                .override(
                                                  font: GoogleFonts.lato(
                                                    fontWeight: FontWeight.w600,
                                                    fontStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .bodyMedium
                                                            .fontStyle,
                                                  ),
                                                  color: Color(0xFFF8F8F8),
                                                  fontSize: 25.0,
                                                  letterSpacing: 0.0,
                                                  fontWeight: FontWeight.w600,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
