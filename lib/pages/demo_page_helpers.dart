import 'package:flutter/material.dart';
import 'package:widgets/style/responsive.dart';
import 'package:widgets/style/responsive_styles.dart';
import 'package:widgets/style/style.dart';
import 'package:widgets/widgets/atoms/app_card.dart';
import 'package:widgets/widgets/atoms/buscador.dart';
import 'package:widgets/widgets/atoms/divisor.dart';
import 'package:widgets/widgets/molecules/fila_tabla.dart';
import 'package:widgets/widgets/molecules/kpi_card.dart';

class DemoPage extends StatelessWidget {
  final String titulo;
  final String subtitulo;
  final String accion;
  final List<Widget> children;

  const DemoPage({
    super.key,
    required this.titulo,
    required this.subtitulo,
    required this.accion,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final esAngosto = constraints.maxWidth < 560;
        final heading = Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(titulo, style: AppStyles.tituloPagina),
            const SizedBox(height: 2),
            Text(subtitulo, style: AppStyles.textoSecundario),
          ],
        );
        final action = ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.blanco,
            foregroundColor: AppColors.carbonProfundo,
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          onPressed: () {},
          child: Text(
            '+ $accion',
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
          ),
        );

        return ListView(
          padding: RStyles.paddingPagina(context),
          children: [
            if (esAngosto)
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [heading, const SizedBox(height: 12), action],
              )
            else
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: heading),
                  const SizedBox(width: 12),
                  action,
                ],
              ),
            const SizedBox(height: 16),
            ...children,
          ],
        );
      },
    );
  }
}

class DemoKpis extends StatelessWidget {
  final List<(String, String, String)> items;

  const DemoKpis({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = constraints.maxWidth >= 960
            ? Responsive.valor(context, movil: 1, tablet: 2, laptop: 4, pc: 4)
            : constraints.maxWidth >= 640
            ? 2
            : 1;
        return GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: columns,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          mainAxisExtent: RStyles.alturaKpi(context),
          children: [
            for (final item in items)
              KpiCard(etiqueta: item.$1, valor: item.$2, detalle: item.$3),
          ],
        );
      },
    );
  }
}

class DemoTable extends StatelessWidget {
  final String titulo;
  final List<String> encabezados;
  final List<List<String>> filas;
  final List<String>? estados;
  final bool conBuscador;

  const DemoTable({
    super.key,
    required this.titulo,
    required this.encabezados,
    required this.filas,
    this.estados,
    this.conBuscador = true,
  });

  @override
  Widget build(BuildContext context) {
    final columnas = [
      for (var i = 0; i < encabezados.length; i++)
        ColumnaTabla(flex: i == 0 ? 3 : 2),
    ];

    return AppCard(
      padding: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
            child: LayoutBuilder(
              builder: (context, headerConstraints) {
                if (headerConstraints.maxWidth < 560) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(titulo, style: AppStyles.tituloItem),
                      if (conBuscador) ...[
                        const SizedBox(height: 12),
                        SizedBox(
                          width: double.infinity,
                          child: Buscador(
                            hint: 'Buscar...',
                            valorInicial: '',
                            onChanged: (_) {},
                          ),
                        ),
                      ],
                    ],
                  );
                }

                return Row(
                  children: [
                    Expanded(child: Text(titulo, style: AppStyles.tituloItem)),
                    if (conBuscador)
                      SizedBox(
                        width: RStyles.anchoBuscadorTabla(context),
                        child: Buscador(
                          hint: 'Buscar...',
                          valorInicial: '',
                          onChanged: (_) {},
                        ),
                      ),
                  ],
                );
              },
            ),
          ),
          const Divisor(),
          LayoutBuilder(
            builder: (context, constraints) {
              final table = Column(
                children: [
                  Container(
                    color: AppColors.grafito.withValues(alpha: 0.3),
                    child: FilaTabla(
                      columnas: columnas,
                      celdas: [
                        for (final encabezado in encabezados)
                          Text(
                            encabezado,
                            style: TextStyle(
                              color: AppColors.gris,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                      ],
                    ),
                  ),
                  for (var i = 0; i < filas.length; i++) ...[
                    const Divisor(),
                    FilaTabla(
                      columnas: columnas,
                      celdas: [
                        for (var j = 0; j < filas[i].length; j++)
                          j == filas[i].length - 1 &&
                                  estados != null &&
                                  i < estados!.length
                              ? DemoStatus(estados![i])
                              : Text(
                                  filas[i][j],
                                  style: TextStyle(
                                    color: AppColors.arena,
                                    fontSize: 14,
                                  ),
                                ),
                      ],
                    ),
                  ],
                ],
              );

              if (constraints.maxWidth < 760) {
                return SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: SizedBox(width: 760, child: table),
                );
              }

              return SizedBox(width: double.infinity, child: table);
            },
          ),
        ],
      ),
    );
  }
}

class DemoStatus extends StatelessWidget {
  final String texto;

  const DemoStatus(this.texto, {super.key});

  @override
  Widget build(BuildContext context) {
    final normalized = texto.toLowerCase();
    final positive = const {
      'activo',
      'recibida',
      'pagada',
      'conforme',
      'correcto',
      'vigente',
      'alta',
    }.contains(normalized);
    final warning = const {
      'bajo',
      'pendiente',
      'por vencer',
      'en proceso',
      'ajuste',
      'cerrada',
    }.contains(normalized);
    final color = positive
        ? AppColors.ok
        : warning
        ? AppColors.alerta
        : AppColors.peligro;

    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.16),
          borderRadius: BorderRadius.circular(999),
        ),
        child: Text(
          texto,
          style: TextStyle(
            color: color,
            fontSize: 11,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}

class DemoFormCard extends StatelessWidget {
  final String titulo;
  final List<(String, String)> fields;

  const DemoFormCard({super.key, required this.titulo, required this.fields});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth >= 640;
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(titulo, style: AppStyles.tituloItem),
              const SizedBox(height: 16),
              for (var i = 0; i < fields.length; i += 2) ...[
                if (i > 0) const SizedBox(height: 14),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(child: DemoField(fields[i].$1, fields[i].$2)),
                    if (isWide && i + 1 < fields.length) ...[
                      const SizedBox(width: 16),
                      Expanded(
                        child: DemoField(fields[i + 1].$1, fields[i + 1].$2),
                      ),
                    ],
                  ],
                ),
                if (!isWide && i + 1 < fields.length) ...[
                  const SizedBox(height: 14),
                  DemoField(fields[i + 1].$1, fields[i + 1].$2),
                ],
              ],
            ],
          );
        },
      ),
    );
  }
}

class DemoField extends StatelessWidget {
  final String label;
  final String value;

  const DemoField(this.label, this.value, {super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: AppStyles.textoSecundario),
        const SizedBox(height: 6),
        TextField(
          readOnly: true,
          controller: TextEditingController(text: value),
          style: TextStyle(color: AppColors.arena, fontSize: 13),
          decoration: AppStyles.buscador(value),
        ),
      ],
    );
  }
}

class DemoBarChart extends StatelessWidget {
  final String titulo;
  final List<(String, double)> datos;

  const DemoBarChart({super.key, required this.titulo, required this.datos});

  @override
  Widget build(BuildContext context) {
    final maximo = datos.fold<double>(0, (m, d) => d.$2 > m ? d.$2 : m);
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(titulo, style: AppStyles.tituloItem),
          const SizedBox(height: 16),
          SizedBox(
            height: 220,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                for (final dato in datos) ...[
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Container(
                          width: 86,
                          height: 160 * dato.$2 / (maximo == 0 ? 1 : maximo),
                          decoration: BoxDecoration(
                            color: AppColors.azulGrafico,
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(dato.$1, style: AppStyles.textoSecundario),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
