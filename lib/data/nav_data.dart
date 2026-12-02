import 'package:flutter/material.dart';
import 'package:widgets/widgets/atoms/app_icons.dart';

import 'package:widgets/pages/inicio/panel/panel_page.dart';
import 'package:widgets/pages/inicio/productos/productos_page.dart';
import 'package:widgets/pages/inicio/inventario/inventario_page.dart';
import 'package:widgets/pages/inicio/movimientos/movimientos_page.dart';
import 'package:widgets/pages/inicio/compras/compras_page.dart';
import 'package:widgets/pages/inicio/ventas/ventas_page.dart';

import 'package:widgets/pages/directorio/proveedores_page.dart';
import 'package:widgets/pages/directorio/clientes_page.dart';
import 'package:widgets/pages/directorio/almacenes_page.dart';

import 'package:widgets/pages/control/conteos_page.dart';
import 'package:widgets/pages/control/lotes_page.dart';
import 'package:widgets/pages/control/reportes_page.dart';
import 'package:widgets/pages/control/auditoria_page.dart';

import 'package:widgets/pages/ajustes/usuarios_page.dart';
import 'package:widgets/pages/ajustes/configuracion_page.dart';

import 'package:widgets/pages/perfil/mi_perfil_page.dart';
import 'package:widgets/pages/perfil/negocio_page.dart';
import 'package:widgets/pages/perfil/plan_page.dart';
import 'package:widgets/pages/perfil/seguridad_page.dart';

class PaginaData {
  final String texto;
  final String icono;
  final Widget pagina;
  const PaginaData(this.texto, this.icono, this.pagina);
}

class GrupoData {
  final String texto;
  final String icono;
  final List<PaginaData> paginas;
  const GrupoData(this.texto, this.icono, this.paginas);
}

const grupos = [
  GrupoData('Inicio', AppIcons.iconsax, [
    PaginaData('Panel principal', AppIcons.panel, PanelPage()),
    PaginaData('Productos', AppIcons.inventarioCaja, ProductosPage()),
    PaginaData('Inventario', AppIcons.inventario, InventarioPage()),
    PaginaData('Movimientos', AppIcons.movimientos, MovimientosPage()),
    PaginaData('Compras', AppIcons.carrito, ComprasPage()),
    PaginaData('Ventas', AppIcons.ventas, VentasPage()),
  ]),
  GrupoData('Agenda', AppIcons.directorio, [
    PaginaData('Proveedores', AppIcons.proveedores, ProveedoresPage()),
    PaginaData('Clientes', AppIcons.clientes, ClientesPage()),
    PaginaData('Almacenes', AppIcons.almacenes, AlmacenesPage()),
  ]),
  GrupoData('Control', AppIcons.control, [
    PaginaData('Conteos físicos', AppIcons.conteos, ConteosPage()),
    PaginaData('Lotes y vencimientos', AppIcons.lotes, LotesPage()),
    PaginaData('Reportes', AppIcons.reportes, ReportesPage()),
    PaginaData('Auditoría', AppIcons.auditoria, AuditoriaPage()),
  ]),
  GrupoData('Ajustes', AppIcons.ajustes, [
    PaginaData('Usuarios y permisos', AppIcons.usuarios, UsuariosPage()),
    PaginaData('Configuración', AppIcons.ajustes, ConfiguracionPage()),
  ]),
  GrupoData('Perfil', AppIcons.profile, [
    PaginaData('Mi perfil', AppIcons.profile, MiPerfilPage()),
    PaginaData('Datos del negocio', AppIcons.negocio, NegocioPage()),
    PaginaData('Plan y facturación', AppIcons.plan, PlanPage()),
    PaginaData('Seguridad', AppIcons.control, SeguridadPage()),
  ]),
];
