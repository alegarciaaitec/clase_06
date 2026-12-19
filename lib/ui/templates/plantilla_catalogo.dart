import 'package:material_ui/material_ui.dart';

class PlantillaCatalogo extends StatelessWidget {
  const PlantillaCatalogo({
    super.key,
    required this.titulo,
    required this.cuerpo, 
    this.acciones = const [],
  });

  final String titulo;
  final Widget cuerpo;
  final List<Widget> acciones;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade200,
      appBar: AppBar(title: Text(titulo), actions: acciones,),
      body: Padding(padding: const EdgeInsetsGeometry.all(16), child: cuerpo),
    );
  }
}
