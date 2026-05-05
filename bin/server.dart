import 'package:shelf/shelf_io.dart' as io;
import 'package:shelf_router/shelf_router.dart';

import '../lib/rotas/CadastroUsuario.dart';

void main() async {
  final router = Router();

  //todas as rotas da API
  router.mount('/', getCadastroUsuarioRoutes());
  

  final server = await io.serve(router, 'localhost', 8081);

  print('Rodando em http://${server.address.host}:${server.port}');
}