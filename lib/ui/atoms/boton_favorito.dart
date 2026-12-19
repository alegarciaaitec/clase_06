import 'package:material_ui/material_ui.dart';

class BotonFavorito extends StatelessWidget {
  const BotonFavorito({super.key, required this.esFavorito, required this.onPressed});

  final bool esFavorito;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onPressed, 
      style: IconButton.styleFrom(backgroundColor: Colors.white70),
      icon: Icon(
        esFavorito ? Icons.favorite : Icons.favorite_border,
        color: esFavorito ? Colors.red: null,
      )
    );
  }
}
