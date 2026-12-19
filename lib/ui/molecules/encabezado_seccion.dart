import 'package:clase_06/ui/atoms/atoms.dart';
import 'package:material_ui/material_ui.dart';

class EncabezadoSeccion extends StatelessWidget {
  const EncabezadoSeccion({
    super.key,
    required this.titulo,
    required this.cantidad,
  });

  final String titulo;
  final int cantidad;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    return Padding(
      padding: EdgeInsetsGeometry.only(bottom: 12),
      child: Row(
        children: [
          Text(titulo, style: tema.textTheme.titleLarge,),
          SizedBox(width: 8,),
          Insignia(texto: '$cantidad', color: tema.colorScheme.primary)
        ],
      ),
    );
  }
}
