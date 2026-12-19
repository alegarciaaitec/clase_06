import 'package:material_ui/material_ui.dart';

class PrecioProducto extends StatelessWidget {
  const PrecioProducto({super.key, required this.precio});

  final double precio;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);

    return Text(
      '\$${precio.toStringAsFixed(2)}',
      style: tema.textTheme.titleMedium?.copyWith(
        fontWeight: FontWeight.bold,
        color: tema.colorScheme.primary,
      ),
    );
  }
}
