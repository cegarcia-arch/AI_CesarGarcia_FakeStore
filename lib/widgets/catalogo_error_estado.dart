import 'package:flutter/material.dart';

class CatalogoErrorEstado extends StatelessWidget {
  const CatalogoErrorEstado({
    super.key,
    required this.onReintentar,
    this.detalle,
  });

  final VoidCallback onReintentar;
  final String? detalle;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final colores = tema.colorScheme;
    final mensajeDetalle = (detalle != null && detalle!.trim().isNotEmpty)
        ? detalle!.trim()
        : 'Revisa tu conexión a internet e intenta nuevamente.';

    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 340),
          child: Semantics(
            liveRegion: true,
            container: true,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ExcludeSemantics(
                  child: Icon(
                    Icons.cloud_off_outlined,
                    size: 56,
                    color: colores.error,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'No se pudieron cargar los productos.',
                  textAlign: TextAlign.center,
                  style: tema.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  mensajeDetalle,
                  textAlign: TextAlign.center,
                  style: tema.textTheme.bodyMedium?.copyWith(
                    color: colores.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 20),
                Semantics(
                  container: true,
                  button: true,
                  label: 'Reintentar cargar el catálogo',
                  excludeSemantics: true,
                  child: FilledButton.icon(
                    onPressed: onReintentar,
                    style: FilledButton.styleFrom(
                      minimumSize: const Size(168, 48),
                    ),
                    icon: const Icon(Icons.refresh),
                    label: const Text('Reintentar'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
