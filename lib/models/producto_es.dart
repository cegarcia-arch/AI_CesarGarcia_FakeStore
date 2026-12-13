import 'package:ai_cesar_garcia_fakestore/models/producto.dart';

// La API publica estos 20 productos en inglés. Conservamos el JSON original
// para no alterar la persistencia y traducimos únicamente el texto visible.
extension ProductoEnEspanol on Producto {
  String get tituloEnEspanol => _textos[titulo.trim()]?.titulo ?? titulo;

  String get descripcionEnEspanol =>
      _textos[titulo.trim()]?.descripcion ?? descripcion;

  String get categoriaEnEspanol => switch (categoria) {
    "men's clothing" => 'Ropa de hombre',
    "women's clothing" => 'Ropa de mujer',
    'jewelery' => 'Joyería',
    'electronics' => 'Electrónica',
    _ => categoria,
  };
}

class _Texto {
  const _Texto(this.titulo, this.descripcion);

  final String titulo;
  final String descripcion;
}

const _textos = <String, _Texto>{
  'Fjallraven - Foldsack No. 1 Backpack, Fits 15 Laptops': _Texto(
    'Mochila Fjallraven para portátil de 15 pulgadas',
    'Mochila de uso diario con un compartimento acolchado para un portátil de hasta 15 pulgadas.',
  ),
  'Mens Casual Premium Slim Fit T-Shirts': _Texto(
    'Camiseta casual de manga larga para hombre',
    'Camiseta ligera y suave, de corte ajustado, mangas en contraste y cuello con tres botones.',
  ),
  'Mens Cotton Jacket': _Texto(
    'Chaqueta de algodón para hombre',
    'Chaqueta para el frío y actividades al aire libre, como caminar, acampar o viajar.',
  ),
  'Mens Casual Slim Fit': _Texto(
    'Camiseta casual ajustada para hombre',
    'Camiseta de corte ajustado. Revisa las medidas antes de elegir la talla.',
  ),
  "John Hardy Women's Legends Naga Gold & Silver Dragon Station Chain Bracelet":
      _Texto(
        'Pulsera John Hardy de dragón en oro y plata',
        'Pulsera de la colección Naga, inspirada en un dragón de agua.',
      ),
  'Solid Gold Petite Micropave': _Texto(
    'Anillo fino de oro con pequeñas piedras',
    'Anillo de oro de diseño delicado. El vendedor indica que acepta cambios o devoluciones dentro de 30 días.',
  ),
  'White Gold Plated Princess': _Texto(
    'Anillo plateado de compromiso',
    'Anillo de estilo clásico para compromiso, boda o aniversario.',
  ),
  'Pierced Owl Rose Gold Plated Stainless Steel Double': _Texto(
    'Aretes dobles de acero con baño de oro rosa',
    'Aretes tipo túnel fabricados en acero inoxidable con acabado de oro rosa.',
  ),
  'WD 2TB Elements Portable External Hard Drive - USB 3.0': _Texto(
    'Disco duro externo WD Elements de 2 TB',
    'Disco portátil de 2 TB con conexión USB 3.0 y compatibilidad con USB 2.0.',
  ),
  'SanDisk SSD PLUS 1TB Internal SSD - SATA III 6 Gb/s': _Texto(
    'Unidad SSD interna SanDisk de 1 TB',
    'Unidad de estado sólido SATA de 1 TB para mejorar el inicio y la carga de aplicaciones.',
  ),
  'Silicon Power 256GB SSD 3D NAND A55 SLC Cache Performance Boost SATA III 2.5':
      _Texto(
        'Unidad SSD Silicon Power de 256 GB',
        'Unidad SATA de 2,5 pulgadas con memoria 3D NAND y caché SLC.',
      ),
  'WD 4TB Gaming Drive Works with Playstation 4 Portable External Hard Drive':
      _Texto(
        'Disco duro externo WD de 4 TB para PS4',
        'Disco portátil de 4 TB para ampliar el espacio de juegos de PlayStation 4.',
      ),
  'Acer SB220Q bi 21.5 inches Full HD (1920 x 1080) IPS Ultra-Thin': _Texto(
    'Monitor Acer de 21,5 pulgadas Full HD',
    'Monitor IPS delgado con resolución Full HD y frecuencia de 75 Hz.',
  ),
  'Samsung 49-Inch CHG90 144Hz Curved Gaming Monitor (LC49HG90DMNXZA) – Super Ultrawide Screen QLED':
      _Texto(
        'Monitor curvo Samsung de 49 pulgadas',
        'Monitor panorámico QLED de 49 pulgadas con frecuencia de 144 Hz.',
      ),
  "BIYLACLESEN Women's 3-in-1 Snowboard Jacket Winter Coats": _Texto(
    'Chaqueta 3 en 1 para mujer',
    'Chaqueta de invierno con forro y capucha desmontables y bolsillos con cierre.',
  ),
  "Lock and Love Women's Removable Hooded Faux Leather Moto Biker Jacket":
      _Texto(
        'Chaqueta de cuero sintético con capucha',
        'Chaqueta de cuero sintético para mujer con capucha desmontable y bolsillos delanteros.',
      ),
  'Rain Jacket Women Windbreaker Striped Climbing Raincoats': _Texto(
    'Impermeable a rayas para mujer',
    'Impermeable ligero con capucha, cintura ajustable y dos bolsillos laterales.',
  ),
  "MBJ Women's Solid Short Sleeve Boat Neck V": _Texto(
    'Camiseta de manga corta con cuello barco',
    'Camiseta ligera y elástica, con manga corta y costuras reforzadas.',
  ),
  "Opna Women's Short Sleeve Moisture": _Texto(
    'Camiseta deportiva de manga corta para mujer',
    'Camiseta ligera y transpirable de poliéster, diseñada para absorber la humedad.',
  ),
  'DANVOUY Womens T Shirt Casual Cotton Short': _Texto(
    'Camiseta casual de algodón para mujer',
    'Camiseta de manga corta con cuello en V y tela suave con algo de elasticidad.',
  ),
};
