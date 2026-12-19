import 'package:clase_06/models/producto.dart';
import 'package:clase_06/ui/atoms/atoms.dart';
import 'package:material_ui/material_ui.dart';

class TarjetaProducto extends StatelessWidget {
  const TarjetaProducto({
    super.key,
    required this.producto,
    required this.onAgregar, 
    required this.esFavorito, 
    required this.onFavorito,
  });

  final Producto producto;
  final VoidCallback onAgregar;
  final bool esFavorito;
  final VoidCallback onFavorito;

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              FotoProducto(icono: producto.icono),
              Positioned(
                top: 4,
                left: 4,
                child: BotonFavorito(esFavorito: esFavorito, onPressed: onFavorito)
              ),
              if (producto.enOferta)
                const Positioned(
                  top: 8,
                  right: 8,
                  child: Insignia(texto: 'Oferta'),
                ),
            ],
          ),
          Padding(
            padding: EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  producto.nombre,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.titleLarge
                      ?.copyWith(fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 4),
                Text(
                  producto.descripcion,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 12),
                Row(
                  children: [
                    PrecioProducto(precio: producto.precio),
                    Spacer(),
                    IconButton(
                      onPressed: onAgregar,
                      icon: Icon(Icons.add_shopping_cart),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
