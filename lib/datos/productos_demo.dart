import 'package:clase_06/models/producto.dart';
import 'package:material_ui/material_ui.dart';

const productosDemo = [
  Producto(
    id: 1,
    nombre: 'Teclado',
    descripcion: 'Mecánico, retroiluminado',
    precio: 25.50,
    icono: Icons.keyboard,
    enOferta: true,
  ),
  Producto(
    id: 2,
    nombre: 'Mouse',
    descripcion: 'Inalámbrico, 1600 DPI',
    precio: 12.00,
    icono: Icons.mouse,
  ),
  Producto(
    id: 3,
    nombre: 'Monitor',
    descripcion: 'Full HD de 24 pulgadas',
    precio: 150.00,
    icono: Icons.desktop_windows,
    enOferta: true,
  ),
  Producto(
    id: 4,
    nombre: 'Audífonos',
    descripcion: 'Con micrófono',
    precio: 30.75,
    icono: Icons.headphones,
  ),
  Producto(
    id: 5,
    nombre: 'Webcam',
    descripcion: 'HD 1080p',
    precio: 40.00,
    icono: Icons.videocam,
  ),
  Producto(
    id: 6,
    nombre: 'Memoria USB',
    descripcion: '64 GB',
    precio: 8.25,
    icono: Icons.usb,
    enOferta: true,
  ),
  Producto(
    id: 7,
    nombre: 'Parlante',
    descripcion: 'Bluetooth portátil',
    precio: 22.00,
    icono: Icons.speaker,
  ),
  Producto(
    id: 8,
    nombre: 'Impresora',
    descripcion: 'Multifunción',
    precio: 95.00,
    icono: Icons.print,
  ),
];
