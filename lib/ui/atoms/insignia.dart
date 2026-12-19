import 'package:material_ui/material_ui.dart';

class Insignia extends StatelessWidget {
  const Insignia({super.key, required this.texto, this.color = Colors.red});

  final String texto;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(texto, style: TextStyle(color: Colors.white)),
    );
  }
}
