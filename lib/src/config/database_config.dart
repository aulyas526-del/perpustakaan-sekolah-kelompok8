class DatabaseConfig {
  final String host;
  final int port;
  final String user;
  final String? password;
  final String database;

  const DatabaseConfig({
    this.host = 'localhost',
    this.port = 3306,
    this.user = 'root',
    this.password,
    this.database = 'db_perpustakaan_sekolah',
  });
}