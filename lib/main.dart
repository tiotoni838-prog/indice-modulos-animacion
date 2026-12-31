import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

import 'data/modulos.dart';

/// Orden de las categorías en la vista "Por tipo".
const List<String> ordenTipos = [
  'Baile',
  'Saludo',
  'Gesto rápido',
  'Celebración',
  'Cargador',
  'Pose',
  'Burla suave',
  'Mira',
];

void main() {
  runApp(const IndiceApp());
}

class IndiceApp extends StatelessWidget {
  const IndiceApp({super.key});

  @override
  Widget build(BuildContext context) {
    const semilla = Color(0xFF6750A4);
    return MaterialApp(
      title: 'Índice de módulos',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: semilla),
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: semilla, brightness: Brightness.dark),
      ),
      home: const IndicePage(),
    );
  }
}

Future<void> _abrirEnlace(BuildContext context, String url) async {
  var ok = false;
  try {
    ok = await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
  } catch (_) {
    ok = false;
  }
  if (!ok && context.mounted) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('No se pudo abrir el navegador. Copia el enlace y ábrelo manualmente.')),
    );
  }
}

class IndicePage extends StatefulWidget {
  const IndicePage({super.key});

  @override
  State<IndicePage> createState() => _IndicePageState();
}

class _IndicePageState extends State<IndicePage> {
  String _consulta = '';
  String? _tipo;
  bool _porTipo = false;

  List<Modulo> get _filtrados {
    final q = _consulta.trim().toLowerCase();
    final lista = modulos.where((m) {
      if (_tipo != null && m.tipo != _tipo) return false;
      if (q.isEmpty) return true;
      return m.titulo.toLowerCase().contains(q) ||
          m.tipo.toLowerCase().contains(q) ||
          m.archivo.toLowerCase().contains(q) ||
          m.numeroTexto.contains(q);
    }).toList();
    if (_porTipo) {
      lista.sort((a, b) {
        final ta = ordenTipos.indexOf(a.tipo);
        final tb = ordenTipos.indexOf(b.tipo);
        if (ta != tb) return ta.compareTo(tb);
        return a.numero.compareTo(b.numero);
      });
    } else {
      lista.sort((a, b) {
        final c = a.numero.compareTo(b.numero);
        return c != 0 ? c : a.tipo.compareTo(b.tipo);
      });
    }
    return lista;
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final filtrados = _filtrados;
    final totalEmotes = modulos.where((m) => m.esEmote).length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Índice de módulos'),
        centerTitle: false,
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 760),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
                  child: TextField(
                    decoration: const InputDecoration(
                      prefixIcon: Icon(Icons.search),
                      hintText: 'Buscar por nombre, tipo o número',
                      border: OutlineInputBorder(),
                      isDense: true,
                    ),
                    onChanged: (v) => setState(() => _consulta = v),
                  ),
                ),
                SizedBox(
                  height: 52,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    children: [
                      _chipTipo('Todos', _tipo == null, () => setState(() => _tipo = null)),
                      for (final t in ordenTipos) _chipTipo(t, _tipo == t, () => setState(() => _tipo = t)),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          modulos.length.toString() + ' archivos · ' + totalEmotes.toString() + ' emotes',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ),
                      SegmentedButton<bool>(
                        showSelectedIcon: false,
                        style: const ButtonStyle(visualDensity: VisualDensity.compact),
                        segments: const [
                          ButtonSegment<bool>(value: false, label: Text('Por número')),
                          ButtonSegment<bool>(value: true, label: Text('Por tipo')),
                        ],
                        selected: {_porTipo},
                        onSelectionChanged: (s) => setState(() => _porTipo = s.first),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 4),
                Expanded(
                  child: filtrados.isEmpty
                      ? Center(
                          child: Padding(
                            padding: const EdgeInsets.all(32),
                            child: Text(
                              'No hay módulos que coincidan con la búsqueda.',
                              style: TextStyle(color: cs.onSurfaceVariant),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        )
                      : _listado(filtrados),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _chipTipo(String texto, bool activo, VoidCallback alTocar) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: ChoiceChip(label: Text(texto), selected: activo, onSelected: (_) => alTocar()),
    );
  }

  Widget _listado(List<Modulo> filtrados) {
    final hijos = <Widget>[];
    String? tipoActual;
    for (final m in filtrados) {
      if (_porTipo && m.tipo != tipoActual) {
        tipoActual = m.tipo;
        final n = filtrados.where((x) => x.tipo == m.tipo).length;
        hijos.add(_Encabezado(texto: m.tipo + ' (' + n.toString() + ')'));
      }
      hijos.add(_TarjetaModulo(modulo: m, onTap: () => _mostrarDetalle(context, m)));
    }
    if (_consulta.trim().isEmpty && _tipo == null) {
      hijos.add(const _Encabezado(texto: 'Material relacionado'));
      for (final r in materialRelacionado) {
        hijos.add(_TarjetaMaterial(item: r));
      }
    }
    hijos.add(const _NotaFinal());
    return ListView(
      padding: const EdgeInsets.fromLTRB(12, 4, 12, 24),
      children: hijos,
    );
  }

  void _mostrarDetalle(BuildContext context, Modulo m) {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (ctx) {
        final etiquetas = <String>[
          'Nº ' + m.numeroTexto,
          m.tipo,
          m.rareza,
          if (m.duracion != null) m.duracion!,
          if (m.sonido != null) m.sonido == true ? 'Con sonido' : 'Sin sonido',
          if (!m.esEmote) 'Accesorio de arma',
        ];
        return Padding(
          padding: EdgeInsets.fromLTRB(20, 0, 20, 24 + MediaQuery.of(ctx).viewPadding.bottom),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(m.titulo, style: Theme.of(ctx).textTheme.titleLarge),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [for (final e in etiquetas) Chip(label: Text(e))],
                ),
                const SizedBox(height: 12),
                SelectableText('Archivo: ' + m.archivo),
                if (m.nota != null) ...[
                  const SizedBox(height: 10),
                  Text(m.nota!),
                ],
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: FilledButton.icon(
                        onPressed: () => _abrirEnlace(ctx, m.enlace),
                        icon: const Icon(Icons.open_in_new),
                        label: const Text('Abrir documento'),
                      ),
                    ),
                    const SizedBox(width: 8),
                    OutlinedButton.icon(
                      onPressed: () async {
                        await Clipboard.setData(ClipboardData(text: m.enlace));
                        if (ctx.mounted) {
                          ScaffoldMessenger.of(ctx).showSnackBar(
                            const SnackBar(content: Text('Enlace copiado')),
                          );
                        }
                      },
                      icon: const Icon(Icons.copy),
                      label: const Text('Copiar'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _Encabezado extends StatelessWidget {
  final String texto;
  const _Encabezado({required this.texto});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 16, 8, 4),
      child: Text(
        texto,
        style: Theme.of(context).textTheme.titleSmall?.copyWith(
              color: Theme.of(context).colorScheme.primary,
              fontWeight: FontWeight.bold,
            ),
      ),
    );
  }
}

class _TarjetaModulo extends StatelessWidget {
  final Modulo modulo;
  final VoidCallback onTap;
  const _TarjetaModulo({required this.modulo, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final m = modulo;
    final partes = <String>[m.tipo, m.rareza];
    if (m.duracion != null) partes.add(m.duracion!);
    if (m.sonido == true) partes.add('con sonido');
    if (!m.esEmote) partes.add('accesorio');
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 4),
      clipBehavior: Clip.antiAlias,
      child: ListTile(
        onTap: onTap,
        leading: CircleAvatar(child: Text(m.numeroTexto)),
        title: Text(m.titulo),
        subtitle: Text(partes.join(' · ')),
        trailing: const Icon(Icons.chevron_right),
      ),
    );
  }
}

class _TarjetaMaterial extends StatelessWidget {
  final MaterialRelacionado item;
  const _TarjetaMaterial({required this.item});

  @override
  Widget build(BuildContext context) {
    final esAudio = item.tipo == 'Audio';
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 4),
      clipBehavior: Clip.antiAlias,
      child: ListTile(
        leading: Icon(esAudio ? Icons.audiotrack : Icons.videocam),
        title: Text(item.nombre, maxLines: 2, overflow: TextOverflow.ellipsis),
        subtitle: const Text('Sin módulo asignado'),
        trailing: const Icon(Icons.open_in_new),
        onTap: () => _abrirEnlace(context, item.enlace),
      ),
    );
  }
}

class _NotaFinal extends StatelessWidget {
  const _NotaFinal();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 24, 8, 0),
      child: Text(
        'Datos tomados de Drive el 31 de diciembre de 2026. El total de la secuencia aún no está confirmado, así que los números sin archivo no se marcan como faltantes.',
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
      ),
    );
  }
}
