import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "IC Control",
      theme: ThemeData(
        primarySwatch: Colors.blue, 
        useMaterial3: true,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: const FormularioControlScreen(),
    );
  }
}

class FormularioControlScreen extends StatefulWidget {
  const FormularioControlScreen({super.key});

  @override
  State<FormularioControlScreen> createState() => _FormularioControlScreenState();
}

class _FormularioControlScreenState extends State<FormularioControlScreen> {
  // Listas primero
  final List<String> _provincias = [
    'Azuay', 'Bolívar', 'Cañar', 'Carchi', 'Chimborazo', 'Cotopaxi', 'El Oro',
    'Esmeraldas', 'Galápagos', 'Guayas', 'Imbabura', 'Loja', 'Los Ríos',
    'Manabí', 'Morona Santiago', 'Napo', 'Orellana', 'Pastaza', 'Pichincha',
    'Santa Elena', 'Santo Domingo de los Tsáchilas', 'Sucumbíos', 'Tungurahua', 'Zamora-Chinchipe'
  ];

  final List<String> _dias = List.generate(31, (index) => (index + 1).toString());
  final List<String> _meses = [
    'Enero', 'Febrero', 'Marzo', 'Abril', 'Mayo', 'Junio',
    'Julio', 'Agosto', 'Septiembre', 'Octubre', 'Noviembre', 'Diciembre'
  ];
  final List<String> _anos = List.generate(74, (index) => (1950 + index).toString());

  // Variables con valores por defecto
  String _selectedProvincia = 'Azuay';
  String _selectedDia = '1';
  String _selectedMes = 'Enero';
  String _selectedAno = '1950';
  String _selectedGenero = 'Femenino';

  // Controladores
  final TextEditingController _nControlController = TextEditingController();
  final TextEditingController _nombresController = TextEditingController();
  final TextEditingController _apellidoPaternoController = TextEditingController();
  final TextEditingController _apellidoMaternoController = TextEditingController();
  final TextEditingController _curpController = TextEditingController();
  final TextEditingController _usuarioController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF8E1),
      appBar: AppBar(
        title: const Text('Sistema de Control'),
        backgroundColor: const Color(0xFF1E88E5),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Fila Superior
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(flex: 1, child: _buildTextField('N. Control', _nControlController)),
                const SizedBox(width: 12),
                Expanded(flex: 2, child: _buildTextField('Nombre', _nombresController)),
                const SizedBox(width: 12),
                Expanded(flex: 2, child: _buildTextField('Apellido Paterno', _apellidoPaternoController)),
                const SizedBox(width: 12),
                Expanded(flex: 2, child: _buildTextField('Apellido Materno', _apellidoMaternoController)),
                const SizedBox(width: 12),
                Expanded(flex: 3, child: _buildDateDropdowns()),
              ],
            ),
            const SizedBox(height: 20),

            // Fila CURP, Usuario, Password
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 2,
                  child: Row(
                    children: [
                      ElevatedButton(
                        onPressed: _generarCURP,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF43A047),
                          foregroundColor: Colors.white,
                        ),
                        child: const Text('Generar'),
                      ),
                      const SizedBox(width: 8),
                      Expanded(child: _buildTextField('CURP', _curpController)),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(flex: 2, child: _buildTextField('Usuario', _usuarioController)),
                const SizedBox(width: 12),
                Expanded(flex: 2, child: _buildPasswordField()),
              ],
            ),
            const SizedBox(height: 20),

            // Fila Género y Provincia/Botones
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(flex: 1, child: _buildGenderCard()),
                const SizedBox(width: 16),
                Expanded(
                  flex: 2,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      _buildDropdown('Provincia', _provincias, _selectedProvincia, (value) {
                        setState(() { _selectedProvincia = value!; });
                      }),
                      const SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          ElevatedButton(
                            onPressed: _guardarInformacion,
                            style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF43A047)),
                            child: const Text('Guardar'),
                          ),
                          const SizedBox(width: 12),
                          ElevatedButton(
                            onPressed: _salir,
                            style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFE53935)),
                            child: const Text('Salir'),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField(String label, TextEditingController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontSize: 14, color: Colors.black87)),
        const SizedBox(height: 4),
        TextField(
          controller: controller,
          decoration: InputDecoration(
            fillColor: Colors.white,
            filled: true,
            hintText: 'Ingrese $label',
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
            contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          ),
        ),
      ],
    );
  }

  Widget _buildPasswordField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Password', style: TextStyle(fontSize: 14, color: Colors.black87)),
        const SizedBox(height: 4),
        TextField(
          controller: _passwordController,
          obscureText: true,
          decoration: InputDecoration(
            fillColor: Colors.white,
            filled: true,
            hintText: 'Ingrese su contraseña',
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
            contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          ),
        ),
      ],
    );
  }

  Widget _buildDateDropdowns() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Fecha de Nacimiento', style: TextStyle(fontSize: 14, color: Colors.black87)),
        const SizedBox(height: 4),
        Row(
          children: [
            Expanded(
              child: _buildDropdown('Día', _dias, _selectedDia, (value) => setState(() { _selectedDia = value!; })),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: _buildDropdown('Mes', _meses, _selectedMes, (value) => setState(() { _selectedMes = value!; })),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: _buildDropdown('Año', _anos, _selectedAno, (value) => setState(() { _selectedAno = value!; })),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildGenderCard() {
    return Card(
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            const Text('Género', style: TextStyle(fontWeight: FontWeight.bold)),
            Row(
              children: [
                Expanded(
                  child: RadioListTile<String>(
                    title: const Text('Femenino'),
                    value: 'Femenino',
                    groupValue: _selectedGenero,
                    onChanged: (value) => setState(() { _selectedGenero = value!; }),
                    contentPadding: EdgeInsets.zero,
                  ),
                ),
                Expanded(
                  child: RadioListTile<String>(
                    title: const Text('Masculino'),
                    value: 'Masculino',
                    groupValue: _selectedGenero,
                    onChanged: (value) => setState(() { _selectedGenero = value!; }),
                    contentPadding: EdgeInsets.zero,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDropdown(String label, List<String> items, String value, Function(String?) onChanged) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontSize: 14, color: Colors.black87)),
        const SizedBox(height: 4),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(color: Colors.grey.shade400),
            borderRadius: BorderRadius.circular(8),
          ),
          child: DropdownButton<String>(
            value: value,
            isExpanded: true,
            underline: const SizedBox(),
            items: items.map((item) => DropdownMenuItem(value: item, child: Text(item))).toList(),
            onChanged: onChanged,
          ),
        ),
      ],
    );
  }

  void _generarCURP() {
    _curpController.text = 'CURP1234';
  }

  void _guardarInformacion() {}

  void _salir() {}
}