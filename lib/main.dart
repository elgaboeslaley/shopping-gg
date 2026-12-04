import 'package:flutter/material.dart';

void main() {
  runApp(const ShoppingGGApp());
}

class ShoppingGGApp extends StatelessWidget {
  const ShoppingGGApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Shopping GG',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF4A148C)),
        useMaterial3: true,
      ),
      home: const MainNavigationScreen(),
    );
  }
}

// --- MODELOS DE DATOS ---
class ProductoItem {
  final int id;
  String nombre;
  double precio;
  int stock;
  String categoria;

  ProductoItem({
    required this.id,
    required this.nombre,
    required this.precio,
    required this.stock,
    required this.categoria,
  });
}

class UsuarioItem {
  final int id;
  String nombre;
  String email;
  String rol; // Administrador, Vendedor, Cliente

  UsuarioItem({
    required this.id,
    required this.nombre,
    required this.email,
    required this.rol,
  });
}

class CategoriaItem {
  final int id;
  String nombre;
  CategoriaItem({required this.id, required this.nombre});
}

class ProveedorItem {
  final int id;
  String nombre;
  String telefono;
  ProveedorItem({required this.id, required this.nombre, required this.telefono});
}

class LogItem {
  final String fecha;
  final String accion;
  final String detalle;

  LogItem({required this.fecha, required this.accion, required this.detalle});
}

// --- PANTALLA PRINCIPAL ---
class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _selectedIndex = 0;
  String activeRole = 'Administrador';

  // Lista de Logs para Auditar y Monitorear Registros
  final List<LogItem> logsAuditoria = [
    LogItem(fecha: '2026-10-27 10:00', accion: 'SISTEMA', detalle: 'Inicio de aplicación Shopping GG'),
  ];

  void _registrarLog(String accion, String detalle) {
    final now = DateTime.now();
    final fechaStr = "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')} ${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}";
    setState(() {
      logsAuditoria.insert(0, LogItem(fecha: fechaStr, accion: accion, detalle: detalle));
    });
  }

  // Datos Base Iniciales
  final List<ProductoItem> productos = [
    ProductoItem(id: 1, nombre: 'Campera Hooded Kali Linux', precio: 250.0, stock: 15, categoria: 'Ropa Alternative'),
    ProductoItem(id: 2, nombre: 'Botas Gothic Platform', precio: 380.0, stock: 8, categoria: 'Calzado Gothic'),
    ProductoItem(id: 3, nombre: 'Polera USFA Systems', precio: 120.0, stock: 25, categoria: 'Poleras & Merch'),
  ];

  final List<UsuarioItem> usuarios = [
    UsuarioItem(id: 1, nombre: 'Gabriel Méndez', email: 'gabriel@shoppinggg.com', rol: 'Administrador'),
    UsuarioItem(id: 2, nombre: 'Carlos Vendedor', email: 'ventas@shoppinggg.com', rol: 'Vendedor'),
    UsuarioItem(id: 3, nombre: 'Ana Cliente', email: 'ana@gmail.com', rol: 'Cliente'),
  ];

  // 7 Categorías Requeridas
  final List<CategoriaItem> categorias = [
    CategoriaItem(id: 1, nombre: 'Ropa Alternative'),
    CategoriaItem(id: 2, nombre: 'Calzado Gothic'),
    CategoriaItem(id: 3, nombre: 'Poleras & Merch'),
    CategoriaItem(id: 4, nombre: 'Accesorios & Joyería'),
    CategoriaItem(id: 5, nombre: 'Pantalones & Jeans'),
    CategoriaItem(id: 6, nombre: 'Chaquetas & Hoodies'),
    CategoriaItem(id: 7, nombre: 'Edición Especial USFA'),
  ];

  final List<ProveedorItem> proveedores = [
    ProveedorItem(id: 1, nombre: 'Textiles Tupiza S.R.L.', telefono: '+591 71234567'),
    ProveedorItem(id: 2, nombre: 'Importadora Gothic Dark', telefono: '+591 78901234'),
  ];

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      _buildProductosModule(),
      _buildUsuariosModule(),
      _buildCategoriasModule(),
      _buildProveedoresModule(),
      _buildReportesModule(),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            const Text('🛍️ Shopping GG', style: TextStyle(fontWeight: FontWeight.bold)),
            const Spacer(),
            DropdownButton<String>(
              value: activeRole,
              underline: const SizedBox(),
              style: const TextStyle(color: Colors.purple, fontWeight: FontWeight.bold),
              items: ['Administrador', 'Vendedor', 'Cliente'].map((String role) {
                return DropdownMenuItem<String>(
                  value: role,
                  child: Text('Rol: $role'),
                );
              }).toList(),
              onChanged: (newRole) {
                if (newRole != null) {
                  setState(() => activeRole = newRole);
                  _registrarLog('CAMBIO ROL', 'Se cambió la vista al rol: $newRole');
                }
              },
            ),
          ],
        ),
        backgroundColor: Colors.purple.shade100,
      ),
      body: pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.deepPurple,
        unselectedItemColor: Colors.grey,
        onTap: (index) => setState(() => _selectedIndex = index),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.inventory_2), label: 'Productos'),
          BottomNavigationBarItem(icon: Icon(Icons.people), label: 'Usuarios'),
          BottomNavigationBarItem(icon: Icon(Icons.category), label: 'Categorías'),
          BottomNavigationBarItem(icon: Icon(Icons.local_shipping), label: 'Proveedores'),
          BottomNavigationBarItem(icon: Icon(Icons.analytics), label: 'Reportes'),
        ],
      ),
    );
  }

  // --- MÓDULO 1: PRODUCTOS ---
  Widget _buildProductosModule() {
    return Scaffold(
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            color: Colors.deepPurple.shade50,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Total de Productos: ${productos.length}', style: const TextStyle(fontWeight: FontWeight.bold)),
                Text('Modo: $activeRole', style: TextStyle(color: Colors.deepPurple.shade900, fontWeight: FontWeight.bold)),
              ],
            ),
          ),
          Expanded(
            child: productos.isEmpty
                ? const Center(child: Text('No hay productos registrados.'))
                : ListView.builder(
                    itemCount: productos.length,
                    padding: const EdgeInsets.all(12),
                    itemBuilder: (context, index) {
                      final p = productos[index];
                      return Card(
                        elevation: 2,
                        margin: const EdgeInsets.only(bottom: 10),
                        child: ListTile(
                          leading: CircleAvatar(
                            backgroundColor: Colors.purple.shade100,
                            child: const Icon(Icons.shopping_bag, color: Colors.purple),
                          ),
                          title: Text(p.nombre, style: const TextStyle(fontWeight: FontWeight.bold)),
                          subtitle: Text('Precio: BS. ${p.precio.toStringAsFixed(2)} | Stock: ${p.stock} u.\nCategoría: ${p.categoria}'),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              if (activeRole != 'Cliente')
                                IconButton(
                                  icon: const Icon(Icons.edit, color: Colors.blue),
                                  onPressed: () => _showEditProductoDialog(p),
                                ),
                              if (activeRole != 'Cliente')
                                IconButton(
                                  icon: const Icon(Icons.delete, color: Colors.red),
                                  onPressed: () {
                                    setState(() => productos.removeWhere((item) => item.id == p.id));
                                    _registrarLog('ELIMINAR PRODUCTO', 'Producto "${p.nombre}" eliminado.');
                                  },
                                ),
                              if (activeRole == 'Cliente')
                                IconButton(
                                  icon: const Icon(Icons.add_shopping_cart, color: Colors.green),
                                  onPressed: () {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(content: Text('🛒 ¡${p.nombre} añadido al carrito!')),
                                    );
                                  },
                                ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: activeRole != 'Cliente'
          ? FloatingActionButton.extended(
              onPressed: _showAddProductoDialog,
              backgroundColor: Colors.deepPurple,
              icon: const Icon(Icons.add, color: Colors.white),
              label: const Text('Nuevo Producto', style: TextStyle(color: Colors.white)),
            )
          : null,
    );
  }

  void _showAddProductoDialog() {
    final nombreCtrl = TextEditingController();
    final precioCtrl = TextEditingController();
    final stockCtrl = TextEditingController();
    String catSeleccionada = categorias.first.nombre;

    showDialog(
      context: context,
      builder: (ctx) {
        return StatefulBuilder(builder: (context, setDialogState) {
          return AlertDialog(
            title: const Text('📦 Registrar Nuevo Producto'),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(controller: nombreCtrl, decoration: const InputDecoration(labelText: 'Nombre del Producto')),
                  TextField(controller: precioCtrl, decoration: const InputDecoration(labelText: 'Precio (BS)'), keyboardType: TextInputType.number),
                  TextField(controller: stockCtrl, decoration: const InputDecoration(labelText: 'Cantidad en Stock'), keyboardType: TextInputType.number),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    value: catSeleccionada,
                    decoration: const InputDecoration(labelText: 'Seleccionar Categoría'),
                    items: categorias.map((c) => DropdownMenuItem(value: c.nombre, child: Text(c.nombre))).toList(),
                    onChanged: (val) => setDialogState(() => catSeleccionada = val!),
                  ),
                ],
              ),
            ),
            actions: [
              TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancelar')),
              ElevatedButton(
                onPressed: () {
                  final nombre = nombreCtrl.text.trim();
                  final precio = double.tryParse(precioCtrl.text.trim()) ?? 0.0;
                  final cleanStock = stockCtrl.text.replaceAll(RegExp(r'[^0-9]'), '');
                  final stock = int.tryParse(cleanStock) ?? 0;

                  if (nombre.isNotEmpty) {
                    setState(() {
                      productos.add(ProductoItem(
                        id: productos.length + 1,
                        nombre: nombre,
                        precio: precio,
                        stock: stock,
                        categoria: catSeleccionada,
                      ));
                    });
                    _registrarLog('CREAR PRODUCTO', 'Creado "$nombre" en categoría "$catSeleccionada"');
                    Navigator.pop(ctx);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('✅ ¡Producto guardado con éxito!'), backgroundColor: Colors.green),
                    );
                  }
                },
                child: const Text('Guardar'),
              ),
            ],
          );
        });
      },
    );
  }

  void _showEditProductoDialog(ProductoItem producto) {
    final nombreCtrl = TextEditingController(text: producto.nombre);
    final precioCtrl = TextEditingController(text: producto.precio.toString());
    final stockCtrl = TextEditingController(text: producto.stock.toString());
    String catSeleccionada = producto.categoria;

    showDialog(
      context: context,
      builder: (ctx) {
        return StatefulBuilder(builder: (context, setDialogState) {
          return AlertDialog(
            title: const Text('✏️ Editar Producto'),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(controller: nombreCtrl, decoration: const InputDecoration(labelText: 'Nombre')),
                  TextField(controller: precioCtrl, decoration: const InputDecoration(labelText: 'Precio (BS)')),
                  TextField(controller: stockCtrl, decoration: const InputDecoration(labelText: 'Stock')),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    value: catSeleccionada,
                    decoration: const InputDecoration(labelText: 'Categoría'),
                    items: categorias.map((c) => DropdownMenuItem(value: c.nombre, child: Text(c.nombre))).toList(),
                    onChanged: (val) => setDialogState(() => catSeleccionada = val!),
                  ),
                ],
              ),
            ),
            actions: [
              TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancelar')),
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    producto.nombre = nombreCtrl.text.trim();
                    producto.precio = double.tryParse(precioCtrl.text.trim()) ?? producto.precio;
                    producto.stock = int.tryParse(stockCtrl.text.replaceAll(RegExp(r'[^0-9]'), '')) ?? producto.stock;
                    producto.categoria = catSeleccionada;
                  });
                  _registrarLog('EDITAR PRODUCTO', 'Producto ID #${producto.id} modificado.');
                  Navigator.pop(ctx);
                },
                child: const Text('Actualizar'),
              ),
            ],
          );
        });
      },
    );
  }

  // --- MÓDULO 2: USUARIOS (CON EDICIÓN SOLICITADA) ---
  Widget _buildUsuariosModule() {
    return Scaffold(
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            color: Colors.blue.shade50,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Cuentas Registradas: ${usuarios.length}', style: const TextStyle(fontWeight: FontWeight.bold)),
                const Text('3 Roles Configurados', style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold)),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: usuarios.length,
              padding: const EdgeInsets.all(12),
              itemBuilder: (context, index) {
                final u = usuarios[index];
                return Card(
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Colors.blue.shade100,
                      child: Text(u.nombre[0]),
                    ),
                    title: Text(u.nombre, style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text(u.email),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Chip(
                          label: Text(u.rol, style: const TextStyle(fontSize: 11, color: Colors.white)),
                          backgroundColor: u.rol == 'Administrador'
                              ? Colors.purple
                              : (u.rol == 'Vendedor' ? Colors.blue : Colors.teal),
                        ),
                        IconButton(
                          icon: const Icon(Icons.edit, color: Colors.teal),
                          onPressed: () => _showEditUsuarioDialog(u),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showAddUsuarioDialog,
        backgroundColor: Colors.blue.shade800,
        icon: const Icon(Icons.person_add, color: Colors.white),
        label: const Text('Nuevo Usuario', style: TextStyle(color: Colors.white)),
      ),
    );
  }

  void _showAddUsuarioDialog() {
    final nombreCtrl = TextEditingController();
    final emailCtrl = TextEditingController();
    String rolSel = 'Vendedor';

    showDialog(
      context: context,
      builder: (ctx) {
        return StatefulBuilder(builder: (context, setDialogState) {
          return AlertDialog(
            title: const Text('👤 Registrar Nuevo Usuario'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(controller: nombreCtrl, decoration: const InputDecoration(labelText: 'Nombre Completo')),
                TextField(controller: emailCtrl, decoration: const InputDecoration(labelText: 'Correo Electrónico')),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  value: rolSel,
                  decoration: const InputDecoration(labelText: 'Rol del Sistema'),
                  items: ['Administrador', 'Vendedor', 'Cliente'].map((r) => DropdownMenuItem(value: r, child: Text(r))).toList(),
                  onChanged: (val) => setDialogState(() => rolSel = val!),
                ),
              ],
            ),
            actions: [
              TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancelar')),
              ElevatedButton(
                onPressed: () {
                  if (nombreCtrl.text.isNotEmpty) {
                    setState(() {
                      usuarios.add(UsuarioItem(
                        id: usuarios.length + 1,
                        nombre: nombreCtrl.text.trim(),
                        email: emailCtrl.text.trim(),
                        rol: rolSel,
                      ));
                    });
                    _registrarLog('CREAR USUARIO', 'Usuario "${nombreCtrl.text}" registrado como $rolSel');
                    Navigator.pop(ctx);
                  }
                },
                child: const Text('Registrar'),
              ),
            ],
          );
        });
      },
    );
  }

  void _showEditUsuarioDialog(UsuarioItem usuario) {
    final nombreCtrl = TextEditingController(text: usuario.nombre);
    final emailCtrl = TextEditingController(text: usuario.email);
    String rolSel = usuario.rol;

    showDialog(
      context: context,
      builder: (ctx) {
        return StatefulBuilder(builder: (context, setDialogState) {
          return AlertDialog(
            title: const Text('✏️ Editar Usuario'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(controller: nombreCtrl, decoration: const InputDecoration(labelText: 'Nombre Completo')),
                TextField(controller: emailCtrl, decoration: const InputDecoration(labelText: 'Correo Electrónico')),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  value: rolSel,
                  decoration: const InputDecoration(labelText: 'Rol del Sistema'),
                  items: ['Administrador', 'Vendedor', 'Cliente'].map((r) => DropdownMenuItem(value: r, child: Text(r))).toList(),
                  onChanged: (val) => setDialogState(() => rolSel = val!),
                ),
              ],
            ),
            actions: [
              TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancelar')),
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    usuario.nombre = nombreCtrl.text.trim();
                    usuario.email = emailCtrl.text.trim();
                    usuario.rol = rolSel;
                  });
                  _registrarLog('EDITAR USUARIO', 'Perfil de usuario #${usuario.id} modificado.');
                  Navigator.pop(ctx);
                },
                child: const Text('Actualizar'),
              ),
            ],
          );
        });
      },
    );
  }

  // --- MÓDULO 3: CATEGORÍAS (7 CATEGORÍAS E INGRESO A PRODUCTOS FILTRADOS) ---
  Widget _buildCategoriasModule() {
    return Scaffold(
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: categorias.length,
        itemBuilder: (context, index) {
          final c = categorias[index];
          final prodsCat = productos.where((p) => p.categoria == c.nombre).toList();

          return Card(
            elevation: 2,
            margin: const EdgeInsets.only(bottom: 10),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: Colors.orange.shade100,
                child: const Icon(Icons.category, color: Colors.orange),
              ),
              title: Text(c.nombre, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text('ID Categoria: #${c.id} | (${prodsCat.length} productos)'),
              trailing: ElevatedButton.icon(
                icon: const Icon(Icons.arrow_forward, size: 16),
                label: const Text('Ingresar'),
                onPressed: () => _verProductosPorCategoria(c.nombre),
              ),
            ),
          );
        },
      ),
    );
  }

  void _verProductosPorCategoria(String categoriaNombre) {
    final prodsFiltrados = productos.where((p) => p.categoria == categoriaNombre).toList();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (ctx) {
        return Container(
          height: MediaQuery.of(context).size.height * 0.7,
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('📦 Productos en "$categoriaNombre"', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const Divider(),
              Expanded(
                child: prodsFiltrados.isEmpty
                    ? const Center(child: Text('No hay productos registrados en esta categoría.'))
                    : ListView.builder(
                        itemCount: prodsFiltrados.length,
                        itemBuilder: (context, idx) {
                          final p = prodsFiltrados[idx];
                          return Card(
                            child: ListTile(
                              title: Text(p.nombre, style: const TextStyle(fontWeight: FontWeight.bold)),
                              subtitle: Text('Precio: BS. ${p.precio} | Stock: ${p.stock} u.'),
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        );
      },
    );
  }

  // --- MÓDULO 4: PROVEEDORES (CON BOTÓN DE AGREGAR SOLICITADO) ---
  Widget _buildProveedoresModule() {
    return Scaffold(
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: proveedores.length,
        itemBuilder: (context, index) {
          final prov = proveedores[index];
          return Card(
            child: ListTile(
              leading: const Icon(Icons.business, color: Colors.teal),
              title: Text(prov.nombre, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text('Teléfono de Contacto: ${prov.telefono}'),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showAddProveedorDialog,
        backgroundColor: Colors.teal,
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text('Nuevo Proveedor', style: TextStyle(color: Colors.white)),
      ),
    );
  }

  void _showAddProveedorDialog() {
    final nombreCtrl = TextEditingController();
    final telCtrl = TextEditingController();

    showDialog(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          title: const Text('🏢 Registrar Nuevo Proveedor'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(controller: nombreCtrl, decoration: const InputDecoration(labelText: 'Nombre de la Empresa / Proveedor')),
              TextField(controller: telCtrl, decoration: const InputDecoration(labelText: 'Teléfono de Contacto')),
            ],
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancelar')),
            ElevatedButton(
              onPressed: () {
                if (nombreCtrl.text.isNotEmpty) {
                  setState(() {
                    proveedores.add(ProveedorItem(
                      id: proveedores.length + 1,
                      nombre: nombreCtrl.text.trim(),
                      telefono: telCtrl.text.trim(),
                    ));
                  });
                  _registrarLog('CREAR PROVEEDOR', 'Proveedor "${nombreCtrl.text}" agregado.');
                  Navigator.pop(ctx);
                }
              },
              child: const Text('Guardar'),
            ),
          ],
        );
      },
    );
  }

  // --- MÓDULO 5: REPORTES Y VER REGISTROS (LOGS DE AUDITORÍA) ---
  Widget _buildReportesModule() {
    final totalStock = productos.fold<int>(0, (sum, p) => sum + p.stock);
    final valorInventario = productos.fold<double>(0.0, (sum, p) => sum + (p.precio * p.stock));

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('📊 Reporte 1: Balance General de Inventario', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: Card(
                  color: Colors.purple.shade50,
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      children: [
                        const Text('Total Unidades Stock', style: TextStyle(color: Colors.purple, fontWeight: FontWeight.bold)),
                        Text('$totalStock u.', style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),
                ),
              ),
              Expanded(
                child: Card(
                  color: Colors.green.shade50,
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      children: [
                        const Text('Valor Total Est.', style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold)),
                        Text('BS. ${valorInventario.toStringAsFixed(2)}', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          const Text('📈 Reporte 2: Resumen Operativo de Usuarios por Rol', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  _buildRoleBar('Administradores', usuarios.where((u) => u.rol == 'Administrador').length, Colors.purple),
                  const SizedBox(height: 8),
                  _buildRoleBar('Vendedores', usuarios.where((u) => u.rol == 'Vendedor').length, Colors.blue),
                  const SizedBox(height: 8),
                  _buildRoleBar('Clientes', usuarios.where((u) => u.rol == 'Cliente').length, Colors.teal),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          
          // BOTÓN DE VER REGISTROS SOLICITADO
          Center(
            child: ElevatedButton.icon(
              icon: const Icon(Icons.history_edu),
              label: const Text('> Ver Registros / Auditoría del Sistema'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
              ),
              onPressed: _showLogsModal,
            ),
          ),
        ],
      ),
    );
  }

  void _showLogsModal() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (ctx) {
        return Container(
          height: MediaQuery.of(context).size.height * 0.75,
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('📑 Registros de Actividad (Logs de Depuración)', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  IconButton(icon: const Icon(Icons.close), onPressed: () => Navigator.pop(ctx)),
                ],
              ),
              const Divider(),
              Expanded(
                child: logsAuditoria.isEmpty
                    ? const Center(child: Text('No hay registros guardados.'))
                    : ListView.builder(
                        itemCount: logsAuditoria.length,
                        itemBuilder: (context, idx) {
                          final log = logsAuditoria[idx];
                          return Card(
                            color: Colors.grey.shade100,
                            child: ListTile(
                              leading: const Icon(Icons.code, color: Colors.indigo),
                              title: Text('[${log.accion}] - ${log.fecha}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                              subtitle: Text(log.detalle),
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildRoleBar(String label, int count, Color color) {
    return Row(
      children: [
        SizedBox(width: 120, child: Text(label, style: const TextStyle(fontWeight: FontWeight.bold))),
        Expanded(
          child: LinearProgressIndicator(
            value: (count / 10).clamp(0.1, 1.0),
            color: color,
            backgroundColor: color.withOpacity(0.1),
            minHeight: 12,
          ),
        ),
        const SizedBox(width: 12),
        Text('$count usuarios', style: const TextStyle(fontWeight: FontWeight.bold)),
      ],
    );
  }
}