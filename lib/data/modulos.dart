/// Datos verificados del índice de módulos (Drive, 31 de diciembre de 2026).
///
/// Regla acordada con Carlos: los números sin archivo NO se marcan como
/// "faltantes", porque el total de la secuencia aún no está confirmado.
class Modulo {
  final int numero;
  final String tipo;
  final String archivo;
  final String titulo;
  final String rareza;
  final String? duracion;
  final bool? sonido;
  final String fileId;
  final bool esEmote;
  final String? nota;

  const Modulo({
    required this.numero,
    required this.tipo,
    required this.archivo,
    required this.titulo,
    required this.rareza,
    required this.fileId,
    this.duracion,
    this.sonido,
    this.esEmote = true,
    this.nota,
  });

  /// Enlace al documento original en Google Drive.
  String get enlace => 'https://docs.google.com/document/d/' + fileId + '/edit';

  /// Número con dos dígitos (01, 02...).
  String get numeroTexto => numero.toString().padLeft(2, '0');
}

const String notaEmotes =
    "Bloqueado en combate directo. Se puede sincronizar con compañeros en el modo 'Emote en pareja'.";

/// Los 17 archivos del índice: 14 emotes y 3 accesorios de arma.
const List<Modulo> modulos = [
  // ---- Emotes (carpeta 12_emotes) ----
  Modulo(numero: 1, tipo: 'Saludo', archivo: '01_saludo_1.md', titulo: 'Emote 1: Saludo Braax', rareza: 'Poco común', duracion: '2 s', sonido: true, fileId: '10WUtIdRZCMCTzT16tUfVDMKTuFo7duVi', nota: notaEmotes),
  Modulo(numero: 2, tipo: 'Celebración', archivo: '02_celebracion_2.md', titulo: 'Emote 2: Celebración Yulon', rareza: 'Rara', duracion: '3 s', sonido: false, fileId: '13YAIk6gc2S6NnpGswjnpVnTGIoX81z7R', nota: notaEmotes),
  Modulo(numero: 4, tipo: 'Pose', archivo: '04_pose_4.md', titulo: 'Emote 4: Pose Xelira', rareza: 'Legendaria', duracion: '2 s', sonido: false, fileId: '10xj3EjI15Lg_tdTGkRs4EupWSgRo_6jT', nota: notaEmotes),
  Modulo(numero: 11, tipo: 'Gesto rápido', archivo: '11_gesto-rapido_11.md', titulo: 'Emote 11: Gesto rápido Vexum', rareza: 'Mítica', duracion: '2 s', sonido: false, fileId: '1kU_giFFwwTobQrXJehx0lXy2AMy4XcAe', nota: notaEmotes),
  Modulo(numero: 17, tipo: 'Gesto rápido', archivo: '17_gesto-rapido_17.md', titulo: 'Emote 17: Gesto rápido Kesel', rareza: 'Mítica', duracion: '8 s', sonido: true, fileId: '1dxOyQEq3Q7w6qKB2hwFkoorqCAUMHU-a', nota: notaEmotes),
  Modulo(numero: 18, tipo: 'Baile', archivo: '18_baile_18.md', titulo: 'Emote 18: Baile Nyxel', rareza: 'Común', duracion: '8 s', sonido: false, fileId: '1G6hEOz-6iycqWFrorBt6dIuIw3-65p17', nota: notaEmotes),
  Modulo(numero: 19, tipo: 'Saludo', archivo: '19_saludo_19.md', titulo: 'Emote 19: Saludo Xelora', rareza: 'Poco común', duracion: '4 s', sonido: true, fileId: '1d6W0ZMpqOx10__Yd4zGB19CJ5qBAx8q9', nota: notaEmotes),
  Modulo(numero: 24, tipo: 'Baile', archivo: '24_baile_24.md', titulo: 'Emote 24: Baile Jorira', rareza: 'Común', duracion: '7 s', sonido: true, fileId: '1dOns2WFosCtraFT8DLAQUd6eojxFLu_6', nota: notaEmotes),
  Modulo(numero: 29, tipo: 'Gesto rápido', archivo: '29_gesto-rapido_29.md', titulo: 'Emote 29: Gesto rápido Miria', rareza: 'Mítica', duracion: '6 s', sonido: false, fileId: '17GAmQH_ZYtExabkjuisZstqMlEWYJGfy', nota: notaEmotes),
  Modulo(numero: 36, tipo: 'Baile', archivo: '36_baile_36.md', titulo: 'Emote 36: Baile Yulor', rareza: 'Común', duracion: '4 s', sonido: false, fileId: '1yJxuMUUTEfklwuJALSc5iO2FA2JYsudV', nota: notaEmotes),
  Modulo(numero: 43, tipo: 'Saludo', archivo: '43_saludo_43.md', titulo: 'Emote 43: Saludo Solys', rareza: 'Poco común', duracion: '7 s', sonido: false, fileId: '1714fJX3rI0XA4EujecAHuhaNVowcnO7P', nota: notaEmotes),
  Modulo(numero: 54, tipo: 'Baile', archivo: '54_baile_54.md', titulo: 'Emote 54: Baile Vexax', rareza: 'Común', duracion: '8 s', sonido: true, fileId: '1Aj5LhlPmSFGSbPljgJLzloRatxiU16gF', nota: notaEmotes),
  Modulo(numero: 56, tipo: 'Celebración', archivo: '56_celebracion_56.md', titulo: 'Emote 56: Celebración Kesora', rareza: 'Rara', duracion: '7 s', sonido: false, fileId: '11xMq1GRtnt1HVcFWwZIetRX1n47uOTwr', nota: notaEmotes),
  Modulo(numero: 57, tipo: 'Burla suave', archivo: '57_burla-suave_57.md', titulo: 'Emote 57: Burla suave Hesora', rareza: 'Épica', duracion: '7 s', sonido: false, fileId: '11zWs_IoF_6w478CFphwo7F_Suzh34nAY', nota: notaEmotes),
  // ---- Accesorios de arma incluidos en el índice (no son emotes) ----
  Modulo(numero: 1, tipo: 'Mira', archivo: '01_mira_punto-1x.md', titulo: 'Mira: Punto 1x', rareza: 'Poco común', fileId: '1W0keF__A4BxoGa9LybC8htdwp5ZBiJjp', esEmote: false),
  Modulo(numero: 16, tipo: 'Cargador', archivo: '16_cargador_ligero.md', titulo: 'Cargador: Ligero', rareza: 'Legendaria', fileId: '1bopUPu6ZR4ldJX3qrFLSIriUapGI12_W', esEmote: false),
  Modulo(numero: 38, tipo: 'Cargador', archivo: '38_modulo_cargador-de-pulso.md', titulo: 'Módulo: Cargador de pulso', rareza: 'Rara', fileId: '1lsQ-EcNWDnTJvOrf1oKqzHRHIRbW7ShU', esEmote: false),
];

class MaterialRelacionado {
  final String nombre;
  final String tipo;
  final String fileId;
  const MaterialRelacionado(this.nombre, this.tipo, this.fileId);
  String get enlace => 'https://drive.google.com/file/d/' + fileId + '/view';
}

/// Material del 21 dic 2026, todavía sin módulo asignado.
const List<MaterialRelacionado> materialRelacionado = [
  MaterialRelacionado('narracion-escuchar.mp3', 'Audio', '1-ysg2Y-RBqMhcnNgcikz8hIOAkZakQzi'),
  MaterialRelacionado(r'59707$tensei-shitara-slime-datta-ken-movie-2-soukai-no-namada-hen-1.mp4', 'Video', '1JFM8p6eCaZkfiSomvb8jQ6mA6-Lzd_sQ'),
  MaterialRelacionado('screen-20260222-142652.mp4', 'Video', '1a3iVXLGzoykQsnLPElnTaUwddKMvU0MR'),
];
