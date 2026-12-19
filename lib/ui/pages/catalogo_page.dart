import 'package:clase_06/datos/productos_demo.dart';
import 'package:clase_06/models/producto.dart';
import 'package:clase_06/ui/molecules/molecules.dart';
import 'package:clase_06/ui/organisms/organisms.dart';
import 'package:clase_06/ui/templates/templates.dart';
import 'package:material_ui/material_ui.dart';

class CatalogoPage extends StatefulWidget {
  const CatalogoPage({super.key, this.cuadricula = false});

  final bool cuadricula;

  @override
  State<CatalogoPage> createState() => _CatalogoPageState();
}

class _CatalogoPageState extends State<CatalogoPage> {
  late bool _cuadricula = widget.cuadricula;
  final List<Producto> _productos = [...productosDemo];
  final Set<int> _favoritos = {};
  String _busqueda = '';
  bool _mostrarFormulario = false;

  List<Producto> get _visibles {
    final q = _busqueda.trim().toLowerCase();
    if (q.isEmpty) return _productos;
    return _productos.where((p) => p.nombre.toLowerCase().contains(q)).toList();
  }

  void _alternarFavorito(Producto p) {
    setState(() {
      if (!_favoritos.remove(p.id)) _favoritos.add(p.id);
    });
  }

  void _avisarAgregado(Producto p) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text('${p.nombre} agregado')));
  }

  void _agregarProducto(String nombre, double precio) {
    setState(() {
      _productos.add(
        Producto(
          id: _productos.length + 1,
          nombre: nombre,
          descripcion: 'Agregado por ti',
          precio: precio,
          icono: Icons.inventory_2,
        ),
      );
      _mostrarFormulario = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final visibles = _visibles;

    return PlantillaCatalogo(
      titulo: 'Catalogo',
      acciones: [
        Center(child: Text('Favoritos: ${_favoritos.length}')),
        IconButton(
          onPressed: () => setState(() => _cuadricula = !_cuadricula),
          icon: Icon(_cuadricula ? Icons.view_list : Icons.grid_view),
        ),
        IconButton(
          onPressed: () => setState(() => _mostrarFormulario = !_mostrarFormulario), 
          icon: Icon(_mostrarFormulario ? Icons.close : Icons.add))
      ],
      cuerpo: Column(
        children: [
          if (_mostrarFormulario)
          Padding(
            padding: EdgeInsets.only(bottom: 12),
            child: FormularioProducto(onGuardar: _agregarProducto)
          ),
          BarraBusqueda(onChanged: (t) => setState(() => _busqueda = t)),
          const SizedBox(height: 12),
          Expanded(
            child: visibles.isEmpty
                ? Center(child: Text('Sin resultados'))
                : _cuadricula
                ? CuadriculaProductos(
                    productos: visibles,
                    favoritos: _favoritos,
                    onFavorito: _alternarFavorito,
                    onAgregar: _avisarAgregado,
                  )
                : ListaProductos(
                    productos: visibles,
                    favoritos: _favoritos,
                    onFavorito: _alternarFavorito,
                    onAgregar: _avisarAgregado,
                  ),
          ),
        ],
      ),
    );
  }
}
