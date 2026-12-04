Característica: Gestión y consulta de resultados del análisis (EP06)
  Como director y responsable de mantenimiento
  Quiero consultar detalles, ubicaciones, notificaciones, correcciones, filtros e historial
  Para monitorear la evolución del deterioro escolar a través del tiempo

  @HU27
  Esquema del escenario: Obtener los resultados del análisis por fotografía
    Dado que las fotografías del colegio han sido procesadas por la IA
    Cuando el director abre la pestaña "Resultados"
    Entonces cada fila muestra la miniatura original junto al diagnóstico "<resultado_foto>"

    Ejemplos:
      | tipo_superficie | resultado_foto              |
      | Muro con mancha | Humedad - Severidad Media   |
      | Muro sano       | No se detectaron daños      |

  @HU28
  Escenario: Ver el detalle de un daño detectado manteniendo filtros
    Dado que el responsable aplicó el filtro "Riesgos Altos" en la lista de resultados
    Cuando toca un ítem para ver la foto ampliada con tipo, severidad, ambiente y fecha y luego regresa
    Entonces el listado principal conserva activos los filtros aplicados previamente

  @HU29
  Esquema del escenario: Consultar ubicación, fecha y descripción de cada daño
    Dado que el responsable abre el detalle técnico de un hallazgo
    Cuando revisa los metadatos geográficos con estado GPS "<estado_gps>"
    Entonces el sistema muestra "<accion_ubicacion>"

    Ejemplos:
      | estado_gps | accion_ubicacion                                                    |
      | Activo     | Pin exacto en el mapa según coordenadas de captura                  |
      | Sin GPS    | Aviso "Ubicación desconocida" y botón "Asignar mapa manualmente"    |

  @HU30
  Escenario: Recibir aviso cuando el análisis de un lote termine
    Dado que se enviaron 200 fotografías del "Colegio San Juan" al servidor
    Cuando el motor de IA culmina el procesamiento del lote completo
    Entonces envía la notificación push "Análisis completado: Colegio San Juan (200 fotos procesadas)"

  @HU31
  Escenario: Reintentar el análisis cuando falle el procesamiento de una foto
    Dado que una fotografía quedó marcada con "Error de análisis" por corte de red
    Cuando el responsable presiona el botón "Reintentar análisis"
    Entonces la fotografía conservada se reprocesa sin perder su asociación al ambiente

  @HU32
  Escenario: Registrar la corrección de un resultado de IA por el ingeniero civil
    Dado que la IA etiquetó por error un cableado como "Fisura"
    Cuando el ingeniero lo corrige a "Sin daño" y guarda el cambio
    Entonces se muestra la etiqueta "Editado por especialista", se registra auditoría y el reporte usa el valor corregido

  @HU33
  Esquema del escenario: Filtrar y buscar resultados combinando criterios
    Dado que el director consulta el listado de hallazgos del colegio
    Cuando aplica los filtros de severidad "<severidad>" y ambiente "<ambiente>"
    Entonces la tabla muestra "<resultado_filtrado>"

    Ejemplos:
      | severidad | ambiente    | resultado_filtrado                                  |
      | Crítico   | Laboratorio | Coincidencias exactas de riesgo crítico en laboratorio |
      | Crítico   | Patio Nuevo | Sin resultados para los filtros aplicados           |

  @HU34
  Escenario: Consultar el historial de resultados anteriores del colegio
    Dado que el colegio cuenta con evaluaciones registradas en 2024, 2025 y 2026
    Cuando el director ingresa a "Historial" y culmina una nueva evaluación hoy
    Entonces las evaluaciones previas permanecen intactas y ordenadas cronológicamente

  @HU35
  Escenario: Comparar resultados entre dos fechas distintas
    Dado que el director selecciona las evaluaciones de marzo y octubre del mismo colegio
    Cuando presiona el botón "Comparar"
    Entonces visualiza un panel comparativo con daños nuevos, empeorados y resueltos por tipo y severidad
