import 'package:material_ui/material_ui.dart';

class FormularioProducto extends StatefulWidget {
  const FormularioProducto({super.key, required this.onGuardar});

  final void Function(String nombre, double precio) onGuardar;

  @override
  State<FormularioProducto> createState() => _FormularioProductoState();
}

class _FormularioProductoState extends State<FormularioProducto> {
  final _formKey = GlobalKey<FormState>();
  String _nombre = '';
  double _precio = 0;

  double? _leerPrecio(String? texto) => double.tryParse((texto ?? '').replaceAll(',', '.'));

  void _enviar() {
    final form = _formKey.currentState;
    if (form == null || !form.validate()) return;
    form.save();
    widget.onGuardar(_nombre, _precio);
    form.reset();
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(12),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: TextFormField(
                      decoration: InputDecoration(labelText: 'Nombre'),
                      validator: (v) => (v == null || v.trim().isEmpty)
                          ? 'Escribe un nombre'
                          : null,
                      onSaved: (v) => _nombre = v?.trim() ?? '',
                    ),
                  ),
                  SizedBox(width: 12),
                  SizedBox(
                    width: 110,
                    child: TextFormField(
                      decoration: InputDecoration(labelText: 'Precio'),
                      keyboardType: TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      validator: (v) {
                        final n = _leerPrecio(v);
                        return (n == null || n <= 0) ? 'Precio inválido' : null;
                      },
                      onSaved: (v) => _precio = _leerPrecio(v) ?? 0,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 12,),
              Align(
                alignment: Alignment.centerRight,
                child: FilledButton(onPressed: _enviar, child: Text('Agregar'))
              )
            ],
          ),
        ),
      ),
    );
  }
}
