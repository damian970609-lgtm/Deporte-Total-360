import 'package:flutter_test/flutter_test.dart';
import 'package:futbollibre_agenda/app_config.dart';

void main() {
  test('la aplicación abre la ruta exacta de Agenda', () {
    final uri = Uri.parse(agendaPageUrl);
    expect(uri.scheme, 'https');
    expect(uri.host, 'futbollibre.cam');
    expect(uri.path, '/agenda');
  });
}
