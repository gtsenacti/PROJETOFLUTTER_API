import 'package:sqlite3/sqlite3.dart';

Database conectar() {
  return sqlite3.open('appComercio.db');
}