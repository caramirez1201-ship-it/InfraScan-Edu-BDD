# language: es
Característica: Generación de reportes técnicos y recomendaciones (EP08)
  Como director de institución educativa, responsable de mantenimiento e ingeniero civil
  Quiero obtener resúmenes, riesgo global, prioridades, validación y exportar o compartir reportes PDF
  Para respaldar decisiones y presentar evidencias oficiales ante UGEL y PRONIED

  @HU41
  Escenario: Obtener un resumen ejecutivo de hallazgos del colegio
    Dado que el director selecciona la evaluación mensual del colegio
    Cuando abre la pestaña "Resumen Ejecutivo"
    Entonces visualiza el conteo total de daños por tipo y severidad junto a un carrusel con las fotos de severidad alta

  @HU42
  Esquema del escenario: Consultar el nivel de riesgo general estimado del colegio
    Dado que el sistema evalúa el porcentaje de daños críticos detectados en el plantel
    Cuando el porcentaje de daños críticos es "<porcentaje_critico>"
    Entonces asigna la etiqueta global "<riesgo_global>" en color "<color>" con su explicación técnica

    Ejemplos:
      | porcentaje_critico | riesgo_global | color    |
      | 40%                | ALTO          | Rojo     |
      | 18%                | MEDIO         | Amarillo |
      | 4%                 | BAJO          | Verde    |

  @HU43
  Escenario: Priorizar los daños detectados de forma automática y manual
    Dado que cada daño recibe una prioridad inicial según su severidad
    Cuando el responsable ordena la tabla por prioridad y edita un daño estabilizado de "Alta" a "Baja"
    Entonces la lista se reordena dinámicamente y guarda la prioridad actualizada

  @HU44
  Escenario: Recibir recomendaciones de acción en lenguaje claro
    Dado que se detectó una "Fisura profunda en muro"
    Cuando el responsable consulta el detalle o imprime el cuadro de anomalías
    Entonces visualiza la recomendación accionable "Apuntalar muro y contactar refuerzo estructural"

  @HU45
  Esquema del escenario: Registrar la validación del ingeniero civil por hallazgo
    Dado que el ingeniero civil audita los hallazgos del "Colegio San Juan"
    Cuando marca un hallazgo con el estado "<estado_auditoria>"
    Entonces el sistema registra su nombre y fecha y aplica "<efecto_reporte>"

    Ejemplos:
      | estado_auditoria | efecto_reporte                                        |
      | Validado         | Se incluye en el reporte final con sello de aprobado  |
      | Corregido        | Se incluye con la clasificación modificada            |
      | Rechazado        | Se excluye totalmente del reporte PDF final           |

  @HU46
  Esquema del escenario: Incluir la validación técnica en el reporte
    Dado que el director genera el reporte de su institución educativa
    Cuando el estado de revisión del ingeniero civil es "<estado_revision>"
    Entonces el documento muestra "<encabezado_validacion>"

    Ejemplos:
      | estado_revision | encabezado_validacion                                        |
      | Completada      | Validado por: Ing. Juan Pérez, CIP: 12345, Fecha: 20/10/26   |
      | Sin revisar     | Pendiente de validación                                      |

  @HU47
  Escenario: Personalizar el contenido del reporte antes de exportar
    Dado que el director abre las opciones de exportación del reporte
    Cuando desactiva "Fotos" y "Recomendaciones" e intenta desactivar "Nombre y ubicación de la institución"
    Entonces el interruptor de datos obligatorios permanece bloqueado y la vista previa omite solo las secciones desactivadas

  @HU48
  Escenario: Exportar el reporte final en PDF con nomenclatura estándar
    Dado que el director configura el reporte del colegio "San Juan" con fecha "2026-11-13"
    Cuando presiona "Descargar en PDF"
    Entonces se descarga el archivo "Reporte_SanJuan_2026-11-13.pdf" con tablas y fotografías legibles

  @HU49
  Esquema del escenario: Compartir el reporte por correo electrónico o enlace
    Dado que el director tiene listo el reporte final de su colegio
    Cuando selecciona el medio de envío "<medio>" hacia "ugel@educacion.gob.pe"
    Entonces el sistema ejecuta "<comportamiento_esperado>"

    Ejemplos:
      | medio          | comportamiento_esperado                                              |
      | Correo SMTP    | Muestra globo verde "Reporte enviado exitosamente"                   |
      | Enlace público | Genera URL con permisos estrictos de solo lectura                    |

  @HU50
  Escenario: Consultar y volver a descargar reportes generados anteriormente
    Dado que existen reportes históricos de 2024, 2025 y 2026 en "Mis reportes"
    Cuando el director selecciona el reporte de 2024 y presiona descargar
    Entonces obtiene inmediatamente el PDF histórico con su fecha, colegio y estado de validación
