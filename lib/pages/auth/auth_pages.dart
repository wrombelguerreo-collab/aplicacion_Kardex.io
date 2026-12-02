import 'package:flutter/material.dart';
import 'package:widgets/style/responsive.dart';
import 'package:widgets/style/style.dart';
import 'package:widgets/widgets/atoms/app_card.dart';
import 'package:widgets/widgets/atoms/app_icons.dart';
import 'package:widgets/widgets/atoms/app_theme_toggle.dart';
import 'package:widgets/widgets/atoms/boton_primario.dart';

class _KardexLogo extends StatelessWidget {
  final double size;

  const _KardexLogo({required this.size});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: appThemeController,
      builder: (context, _) {
        return Image.asset(
          appThemeController.esOscuro
              ? AppIcons.logoParaTemaOscuro
              : AppIcons.logoParaTemaClaro,
          width: size,
          height: size,
          fit: BoxFit.contain,
        );
      },
    );
  }
}

class IniciarSesionPage extends StatelessWidget {
  const IniciarSesionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const _AuthPage(crearCuenta: false, formulario: _LoginForm());
  }
}

class CrearCuentaPage extends StatelessWidget {
  const CrearCuentaPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const _AuthPage(crearCuenta: true, formulario: _RegisterForm());
  }
}

class _AuthPage extends StatelessWidget {
  final bool crearCuenta;
  final Widget formulario;

  const _AuthPage({required this.crearCuenta, required this.formulario});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final escritorio = constraints.maxWidth >= 900;
            if (escritorio) {
              return Padding(
                padding: const EdgeInsets.all(18),
                child: Row(
                  children: [
                    Expanded(
                      flex: 11,
                      child: _BrandPanel(
                        crearCuenta: crearCuenta,
                        altura: constraints.maxHeight - 36,
                      ),
                    ),
                    Expanded(
                      flex: 9,
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 48,
                          vertical: 32,
                        ),
                        child: Center(
                          child: ConstrainedBox(
                            constraints: const BoxConstraints(maxWidth: 460),
                            child: formulario,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }

            return SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      const _KardexLogo(size: 32),
                      const SizedBox(width: 8),
                      Text(
                        'Kardex.io',
                        style: TextStyle(
                          color: AppColors.arena,
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          letterSpacing: -0.2,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 480),
                    child: formulario,
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

class _BrandPanel extends StatelessWidget {
  final bool crearCuenta;
  final double altura;

  const _BrandPanel({required this.crearCuenta, required this.altura});

  @override
  Widget build(BuildContext context) {
    final esMovil = Responsive.de(context) == Dispositivo.movil;
    final titulo = crearCuenta
        ? 'Crea tu cuenta y empieza a ordenar tu negocio'
        : 'Controla tu inventario, compras y ventas en un solo lugar';
    final descripcion = crearCuenta
        ? 'Registra tu negocio en pocos pasos y comienza a controlar tu stock, compras y ventas.'
        : 'Gestiona productos, stock, proveedores y clientes de tu negocio de forma simple.';

    return SizedBox(
      height: altura,
      child: AppCard(
        padding: const EdgeInsets.all(36),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const _KardexLogo(size: 42),
                const SizedBox(width: 10),
                Text(
                  'Kardex.io',
                  style: TextStyle(
                    color: AppColors.arena,
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    letterSpacing: -0.2,
                  ),
                ),
                const Spacer(),
                const AppThemeToggle(),
              ],
            ),
            const Spacer(),
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 570),
              child: Text(
                titulo,
                style: TextStyle(
                  color: AppColors.arena,
                  fontSize: esMovil ? 34 : 42,
                  height: 1.08,
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.5,
                ),
              ),
            ),
            const SizedBox(height: 16),
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: Text(
                descripcion,
                style: TextStyle(
                  color: AppColors.gris,
                  fontSize: 15,
                  height: 1.6,
                ),
              ),
            ),
            const Spacer(),
            if (crearCuenta)
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _Feature(texto: 'Control de stock en tiempo real'),
                  SizedBox(height: 12),
                  _Feature(texto: 'Alertas de stock bajo y vencimientos'),
                  SizedBox(height: 12),
                  _Feature(texto: 'Reportes de compras y ventas'),
                ],
              )
            else
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: const [
                  _Pill('Productos'),
                  _Pill('Inventario'),
                  _Pill('Compras'),
                  _Pill('Ventas'),
                ],
              ),
          ],
        ),
      ),
    );
  }
}

class _Pill extends StatelessWidget {
  final String texto;

  const _Pill(this.texto);

  @override
  Widget build(BuildContext context) {
    final fondo = Color.alphaBlend(
      AppColors.arena.withValues(alpha: 0.08),
      AppColors.carbon,
    );
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
      decoration: BoxDecoration(
        color: fondo,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        texto,
        style: TextStyle(
          color: AppColors.arena,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class _Feature extends StatelessWidget {
  final String texto;

  const _Feature({required this.texto});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Icon(Icons.check, color: AppColors.ok, size: 18),
        const SizedBox(width: 10),
        Text(texto, style: TextStyle(color: AppColors.gris, fontSize: 13)),
      ],
    );
  }
}

class _AuthFormHeading extends StatelessWidget {
  final String titulo;
  final String subtitulo;

  const _AuthFormHeading({required this.titulo, required this.subtitulo});

  @override
  Widget build(BuildContext context) {
    final esMovil = MediaQuery.sizeOf(context).width < 900;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          titulo,
          style: TextStyle(
            color: AppColors.arena,
            fontSize: esMovil ? 26 : 30,
            fontWeight: FontWeight.w700,
            letterSpacing: -0.3,
          ),
        ),
        const SizedBox(height: 6),
        Text(subtitulo, style: TextStyle(color: AppColors.gris, fontSize: 13)),
        SizedBox(height: esMovil ? 16 : 24),
      ],
    );
  }
}

class _AuthInput extends StatefulWidget {
  final String etiqueta;
  final String hint;
  final bool password;
  final TextInputType? keyboardType;
  final TextEditingController? controller;

  const _AuthInput({
    required this.etiqueta,
    required this.hint,
    this.password = false,
    this.keyboardType,
    this.controller,
  });

  @override
  State<_AuthInput> createState() => _AuthInputState();
}

class _AuthInputPair extends StatelessWidget {
  final Widget primero;
  final Widget segundo;

  const _AuthInputPair({required this.primero, required this.segundo});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth < 320) {
          return Column(
            children: [primero, const SizedBox(height: 12), segundo],
          );
        }
        return Row(
          children: [
            Expanded(child: primero),
            const SizedBox(width: 14),
            Expanded(child: segundo),
          ],
        );
      },
    );
  }
}

class _AuthInputState extends State<_AuthInput> {
  bool _oculta = true;

  @override
  Widget build(BuildContext context) {
    final esMovil = MediaQuery.sizeOf(context).width < 900;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.etiqueta,
          style: TextStyle(color: AppColors.gris, fontSize: 12),
        ),
        SizedBox(height: esMovil ? 6 : 7),
        TextField(
          controller: widget.controller,
          obscureText: widget.password && _oculta,
          keyboardType: widget.keyboardType,
          style: TextStyle(color: AppColors.arena, fontSize: 14),
          decoration: AppStyles.buscador(widget.hint).copyWith(
            prefixIcon: const SizedBox.shrink(),
            prefixIconConstraints: const BoxConstraints(),
            suffixIcon: widget.password
                ? IconButton(
                    tooltip: _oculta
                        ? 'Mostrar contraseña'
                        : 'Ocultar contraseña',
                    onPressed: () => setState(() => _oculta = !_oculta),
                    icon: Icon(
                      _oculta
                          ? Icons.visibility_outlined
                          : Icons.visibility_off_outlined,
                      color: AppColors.gris,
                      size: 19,
                    ),
                  )
                : null,
            contentPadding: EdgeInsets.symmetric(
              horizontal: 14,
              vertical: esMovil ? 13 : 16,
            ),
          ),
        ),
      ],
    );
  }
}

class _LoginForm extends StatefulWidget {
  const _LoginForm();

  @override
  State<_LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<_LoginForm> {
  bool _recordarme = false;
  final _usuarioController = TextEditingController();
  final _contrasenaController = TextEditingController();

  @override
  void dispose() {
    _usuarioController.dispose();
    _contrasenaController.dispose();
    super.dispose();
  }

  void _iniciarSesion() {
    if (_usuarioController.text.trim().isEmpty ||
        _contrasenaController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Completa tu usuario y contraseña')),
      );
      return;
    }

    Navigator.pushReplacementNamed(context, '/app');
  }

  @override
  Widget build(BuildContext context) {
    final esMovil = MediaQuery.sizeOf(context).width < 900;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const _AuthFormHeading(
          titulo: 'Iniciar sesión',
          subtitulo: 'Ingresa tus datos para continuar',
        ),
        _AuthInput(
          etiqueta: 'Usuario o correo',
          hint: 'usuario@correo.com',
          keyboardType: TextInputType.emailAddress,
          controller: _usuarioController,
        ),
        SizedBox(height: esMovil ? 12 : 18),
        _AuthInput(
          etiqueta: 'Contraseña',
          hint: 'Ingresa tu contraseña',
          password: true,
          controller: _contrasenaController,
        ),
        SizedBox(height: esMovil ? 12 : 16),
        Row(
          children: [
            Expanded(
              child: InkWell(
                onTap: () => setState(() => _recordarme = !_recordarme),
                child: Row(
                  children: [
                    Checkbox(
                      value: _recordarme,
                      onChanged: (value) =>
                          setState(() => _recordarme = value ?? false),
                      activeColor: AppColors.arena,
                    ),
                    Text(
                      'Recordarme',
                      style: TextStyle(color: AppColors.gris, fontSize: 12),
                    ),
                  ],
                ),
              ),
            ),
            TextButton(
              onPressed: () => _mensajeDemo(context),
              child: Text(
                '¿Olvidaste tu contraseña?',
                style: TextStyle(
                  color: AppColors.arena,
                  fontSize: 12,
                  decoration: TextDecoration.underline,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        BotonPrimario(
          texto: 'Iniciar sesión',
          expandido: true,
          onTap: _iniciarSesion,
        ),
        const SizedBox(height: 18),
        _AuthSwitch(
          texto: '¿No tienes cuenta?',
          accion: 'Regístrate',
          ruta: '/crear-cuenta',
        ),
      ],
    );
  }
}

class _RegisterForm extends StatefulWidget {
  const _RegisterForm();

  @override
  State<_RegisterForm> createState() => _RegisterFormState();
}

class _RegisterFormState extends State<_RegisterForm> {
  bool _aceptaTerminos = false;
  final _nombresController = TextEditingController();
  final _apellidosController = TextEditingController();
  final _negocioController = TextEditingController();
  final _correoController = TextEditingController();
  final _contrasenaController = TextEditingController();
  final _confirmarContrasenaController = TextEditingController();

  @override
  void dispose() {
    _nombresController.dispose();
    _apellidosController.dispose();
    _negocioController.dispose();
    _correoController.dispose();
    _contrasenaController.dispose();
    _confirmarContrasenaController.dispose();
    super.dispose();
  }

  void _crearCuenta() {
    final campos = [
      _nombresController.text,
      _apellidosController.text,
      _negocioController.text,
      _correoController.text,
      _contrasenaController.text,
      _confirmarContrasenaController.text,
    ];

    if (campos.any((campo) => campo.trim().isEmpty)) {
      _mostrarError('Completa todos los campos');
      return;
    }
    if (_contrasenaController.text != _confirmarContrasenaController.text) {
      _mostrarError('Las contraseñas no coinciden');
      return;
    }
    if (!_aceptaTerminos) {
      _mostrarError('Acepta los términos y condiciones');
      return;
    }

    Navigator.pushReplacementNamed(context, '/app');
  }

  void _mostrarError(String mensaje) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(mensaje)));
  }

  @override
  Widget build(BuildContext context) {
    final esMovil = MediaQuery.sizeOf(context).width < 900;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const _AuthFormHeading(
          titulo: 'Crear cuenta',
          subtitulo: 'Completa tus datos para registrarte',
        ),
        _AuthInputPair(
          primero: _AuthInput(
            etiqueta: 'Nombres',
            hint: 'Tus nombres',
            controller: _nombresController,
          ),
          segundo: _AuthInput(
            etiqueta: 'Apellidos',
            hint: 'Tus apellidos',
            controller: _apellidosController,
          ),
        ),
        SizedBox(height: esMovil ? 12 : 16),
        _AuthInput(
          etiqueta: 'Nombre del negocio',
          hint: 'Nombre de tu negocio',
          controller: _negocioController,
        ),
        SizedBox(height: esMovil ? 12 : 16),
        _AuthInput(
          etiqueta: 'Correo electrónico',
          hint: 'usuario@correo.com',
          keyboardType: TextInputType.emailAddress,
          controller: _correoController,
        ),
        SizedBox(height: esMovil ? 12 : 16),
        if (esMovil) ...[
          _AuthInput(
            etiqueta: 'Contraseña',
            hint: 'Crea una contraseña',
            password: true,
            controller: _contrasenaController,
          ),
          const SizedBox(height: 12),
          _AuthInput(
            etiqueta: 'Confirmar contraseña',
            hint: 'Repite tu contraseña',
            password: true,
            controller: _confirmarContrasenaController,
          ),
        ] else
          _AuthInputPair(
            primero: _AuthInput(
              etiqueta: 'Contraseña',
              hint: 'Crea una contraseña',
              password: true,
              controller: _contrasenaController,
            ),
            segundo: _AuthInput(
              etiqueta: 'Confirmar contraseña',
              hint: 'Repite tu contraseña',
              password: true,
              controller: _confirmarContrasenaController,
            ),
          ),
        const SizedBox(height: 14),
        Row(
          children: [
            Checkbox(
              value: _aceptaTerminos,
              onChanged: (value) =>
                  setState(() => _aceptaTerminos = value ?? false),
              activeColor: AppColors.arena,
            ),
            Expanded(
              child: Wrap(
                children: [
                  Text(
                    'Acepto los ',
                    style: TextStyle(color: AppColors.gris, fontSize: 12),
                  ),
                  GestureDetector(
                    onTap: () => _mensajeDemo(context),
                    child: Text(
                      'términos y condiciones',
                      style: TextStyle(
                        color: AppColors.arena,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        BotonPrimario(
          texto: 'Crear cuenta',
          expandido: true,
          onTap: _crearCuenta,
        ),
        const SizedBox(height: 18),
        _AuthSwitch(
          texto: '¿Ya tienes cuenta?',
          accion: 'Inicia sesión',
          ruta: '/iniciar-sesion',
        ),
      ],
    );
  }
}

class _AuthSwitch extends StatelessWidget {
  final String texto;
  final String accion;
  final String ruta;

  const _AuthSwitch({
    required this.texto,
    required this.accion,
    required this.ruta,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      alignment: WrapAlignment.center,
      children: [
        Text(texto, style: TextStyle(color: AppColors.gris, fontSize: 12)),
        TextButton(
          onPressed: () => Navigator.pushNamed(context, ruta),
          style: TextButton.styleFrom(
            padding: const EdgeInsets.only(left: 4),
            minimumSize: Size.zero,
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
          child: Text(
            accion,
            style: TextStyle(
              color: AppColors.arena,
              fontSize: 12,
              fontWeight: FontWeight.w600,
              decoration: TextDecoration.underline,
            ),
          ),
        ),
      ],
    );
  }
}

void _mensajeDemo(BuildContext context) {
  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Text(
        'Vista de demostración: la autenticación no está conectada.',
      ),
    ),
  );
}
