class DataService {
  static final List<Map<String, String>> _credenciales = [
    {
      'user': 'fb_user1',
      'password': '123456',
      'plataforma': 'Facebook',
      'description': 'Cuenta personal'
    },
    {
      'user': 'fb_user2',
      'password': '123456',
      'plataforma': 'Facebook',
      'description': 'Cuenta trabajo'
    },
    {
      'user': 'ig_user1',
      'password': '123456',
      'plataforma': 'Instagram',
      'description': 'Instagram principal'
    },
  ];

  static List<Map<String, dynamic>> obtenerResumen() {
    final Map<String, int> conteo = {};

    for (var c in _credenciales) {
      conteo[c['plataforma']!] =
          (conteo[c['plataforma']!] ?? 0) + 1;
    }

    return conteo.entries
        .map((e) => {
              'plataforma': e.key,
              'total': e.value,
            })
        .toList();
  }

  static List<Map<String, String>> obtenerPorPlataforma(String plataforma) {
    return _credenciales
        .where((c) => c['plataforma'] == plataforma)
        .toList();
  }

  static void agregarCredencial(
    String user,
    String password,
    String plataforma,
    String description,
  ) {
    _credenciales.add({
      'user': user,
      'password': password,
      'plataforma': plataforma,
      'description': description,
    });
  }
}
