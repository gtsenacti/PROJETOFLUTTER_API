import 'dart:convert';
import 'package:shelf/shelf.dart';
import 'package:shelf_router/shelf_router.dart';
import '../conectar.dart';

Router getCadastroUsuarioRoutes() {
  final router = Router();

  // GET
  router.get('/CadastroUsuario', (Request request) {
    final db = conectar();

    final result = db.select('''
      SELECT IDCadastroUsuario, NomeUsuario, SenhaUsuario, SetorUsuario 
      FROM CadastroUsuario
    ''');

    final dados = result.map((row) => {
          "id": row['IDCadastroUsuario'],
          "NomeUsuario": row['NomeUsuario'],
          "SenhaUsuario": row['SenhaUsuario'],
          "SetorUsuario": row['SetorUsuario'],
        }).toList();

    db.dispose();

    return Response.ok(jsonEncode(dados),
        headers: {'Content-Type': 'application/json'});
  });

  // POST
  router.post('/CadastroUsuario', (Request request) async {
    final body = await request.readAsString();
    final data = jsonDecode(body);

    final db = conectar();

    db.execute(
      '''
      INSERT INTO CadastroUsuario (NomeUsuario, SenhaUsuario, SetorUsuario)
      VALUES (?, ?, ?)
    ''',
      [data["NomeUsuario"], data["SenhaUsuario"], data["SetorUsuario"]],
    );

    final id = db.lastInsertRowId;

    db.dispose();

    return Response(201,
        body: jsonEncode({"id": id, ...data}),
        headers: {'Content-Type': 'application/json'});
  });

  return router;
}