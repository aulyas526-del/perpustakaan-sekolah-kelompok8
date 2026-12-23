import 'package:mysql1/mysql1.dart';
import '../config/database_config.dart';

class DatabaseHandle {
  final MySqlConnection connection;

  DatabaseHandle(this.connection);

  Future<void> close() async {
    await connection.close();
  }
}

Future<DatabaseHandle> openDatabase(DatabaseConfig config) async {
  final settings = ConnectionSettings(
    host: config.host,
    port: config.port,
    user: config.user,
    password: config.password,
    db: config.database,
  );
  final conn = await MySqlConnection.connect(settings);
  return DatabaseHandle(conn);
}