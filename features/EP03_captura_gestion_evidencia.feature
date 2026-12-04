#language: es
Característica: Captura y gestión de evidencia fotográfica (EP03)
  Como responsable de la evaluación en InfraScan Edu
  Quiero seleccionar ambientes, capturar o cargar fotografías y gestionarlas
  Para enviar evidencias visuales confiables al motor de análisis

  @HU10
  Esquema del escenario: Seleccionar el ambiente que será fotografiado
    Dado que el colegio tiene ambientes registrados en la evaluación
    Cuando el responsable selecciona el ambiente "<ambiente>" desde la lista principal
    Entonces el sistema muestra el mensaje de preparación "<notificacion>"
    Y vincula las siguientes capturas a la galería de "<ambiente>"

    Ejemplos:
      | ambiente      | notificacion                          |
      | Aula 101      | Va a tomar fotos en Aula 101          |
      | Patio Central | Va a tomar fotos en Patio Central     |
      | Baño 01       | Va a tomar fotos en Baño 01           |

  @HU11
  Esquema del escenario: Capturar fotografías de los ambientes con vista previa
    Dado que el responsable se encuentra dentro del ambiente "Aula 101"
    Cuando captura una fotografía de una patología con resultado "<calidad_toma>"
    Entonces la aplicación muestra la vista previa en pantalla completa
    Y habilita la acción "<accion_disponible>"

    Ejemplos:
      | calidad_toma | accion_disponible            |
      | nítida       | Confirmar y guardar captura  |
      | borrosa      | Descartar y repetir captura  |

  @HU12
  Esquema del escenario: Cargar fotografías desde el dispositivo validando formato
    Dado que el responsable selecciona la opción "Subir desde galería"
    Cuando intenta cargar el archivo "<nombre_archivo>" de formato "<formato>"
    Entonces el sistema responde con el estado "<estado_carga>" y el mensaje "<mensaje>"

    Ejemplos:
      | nombre_archivo     | formato | estado_carga | mensaje                                                      |
      | grieta_columna.jpg | JPEG    | Aceptado     | Foto cargada con éxito                                       |
      | humedad_techo.png  | PNG     | Aceptado     | Foto cargada con éxito                                       |
      | informe_ugel.pdf   | PDF     | Rechazado    | Formato no válido. Solo se admiten archivos JPEG o PNG       |

  @HU13
  Escenario: Visualizar las fotografías registradas organizadas por ambiente
    Dado que el responsable ha registrado fotografías en múltiples ambientes:
      | ambiente    | cantidad_fotos | patologia_visible |
      | Aula 101    | 5              | Humedad en muro   |
      | Baño 01     | 2              | Desprendimiento   |
    Cuando abre la galería general de la evaluación
    Entonces las miniaturas aparecen agrupadas por el nombre de su ambiente
    Y al tocar una fotografía se expande a pantalla completa mostrando el encabezado "Ambiente: Aula 101"

  @HU14
  Esquema del escenario: Eliminar o reemplazar fotografías registradas
    Dado que el responsable visualiza las fotografías registradas en el ambiente "Patio"
    Cuando mantiene presionada una miniatura y elige la opción "<opcion>"
    Entonces el sistema ejecuta la acción "<resultado_accion>" manteniendo la integridad del ambiente "Patio"

    Ejemplos:
      | opcion     | resultado_accion                                                        |
      | Eliminar   | Muestra el diálogo "¿Está seguro de eliminar esta foto?" antes de borrar |
      | Reemplazar | Sustituye la miniatura anterior alojando la nueva foto en "Patio"       |

  @HU15
  Esquema del escenario: Enviar fotografías asociadas a un ambiente para su análisis
    Dado que existen fotografías vinculadas al ambiente "Laboratorio"
    Cuando el responsable revisa el resumen del lote y presiona "Enviar" bajo conexión "<estado_red>"
    Entonces el sistema muestra el aviso "<mensaje_envio>"

    Ejemplos:
      | estado_red | mensaje_envio                                                  |
      | estable    | Fotografías enviadas y recibidas por el servidor               |
      | caída      | Error de conexión. Presione Reintentar                         |
