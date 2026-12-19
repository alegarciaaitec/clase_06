import 'package:material_ui/material_ui.dart';

class FotoProducto extends StatelessWidget {
  const FotoProducto({super.key, required this.icono});

  final IconData icono;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 140,
      width: double.infinity,
      color: Theme.of(context).colorScheme.primaryContainer,
      child: Center(child: Icon(icono, size: 64,),),
    );
  }
}
