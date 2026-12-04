Característica: Procesamiento de imágenes y detección de daños mediante IA (EP04)
  Como evaluador de campo y administrador en InfraScan Edu
  Quiero enviar fotografías con metadatos, validar su calidad y obtener diagnósticos con IA
  Para priorizar intervenciones y almacenar el historial técnico del colegio

  @HU16
  Escenario: Carga y recepción de imágenes junto con metadatos GPS
    Dado que el evaluador selecciona "Enviar al motor" para el ambiente "Aula 102"
    Cuando sube las siguientes fotografías de alta resolución:
      | archivo      | formato | tamano_mb | latitud   | longitud   |
      | muro_a1.jpeg | JPEG    | 4.2       | -12.0464  | -77.0428   |
      | techo_a1.png | PNG     | 5.0       | -12.0465  | -77.0429   |
    Entonces el sistema adjunta automáticamente el código del colegio, sector y coordenadas GPS
    Y muestra la confirmación visual "Subida exitosa a la nube"

  @HU17
  Esquema del escenario: Validación preliminar de calidad fotográfica
    Dado que el evaluador captura una fotografía en campo
    Cuando el algoritmo local evalúa la nitidez e iluminación de la imagen con estado "<condicion>"
    Entonces muestra el resultado "<alerta_calidad>"

    Ejemplos:
      | condicion   | alerta_calidad                                              |
      | óptima      | Imagen apta para procesamiento                              |
      | oscura      | Foto oscura, por favor repita la toma con mejor iluminación |
      | desenfocada | Foto borrosa o desenfocada, repita la captura               |

  @HU18
  Esquema del escenario: Procesamiento automatizado de detección de patologías constructivas
    Dado que una fotografía válida ingresa al modelo de visión por computadora
    Cuando el modelo analiza la superficie dañada con patrón "<patron_visual>"
    Entonces retorna la etiqueta estandarizada "<tipologia_dano>"

    Ejemplos:
      | patron_visual              | tipologia_dano  |
      | abertura lineal en columna | Fisura          |
      | mancha oscura filtrada     | Humedad         |
      | exposición de acero        | Corrosión       |
      | caída de tarrajeo          | Desprendimiento |

  @HU19
  Esquema del escenario: Generación de cuadros delimitadores y nivel de severidad
    Dado que el modelo de IA detectó un daño en la fotografía analizada
    Cuando el usuario abre el resultado en pantalla
    Entonces se superpone un polígono coloreado sobre la zona afectada con certeza "<certeza>" y nivel "<nivel_riesgo>"

    Ejemplos:
      | patologia | certeza | nivel_riesgo | color_marco |
      | Humedad   | 94%     | Medio        | Amarillo    |
      | Grieta    | 96%     | Alto/Crítico | Rojo        |
      | Desgaste  | 88%     | Bajo         | Verde       |

  @HU20
  Escenario: Almacenamiento estructurado del historial de inferencias de IA
    Dado que la fotografía analizada ha sido procesada con los siguientes datos:
      | fecha      | coordenadas    | tipologia_dano | nivel_riesgo |
      | 15/10/2026 | -12.04, -77.02 | Grieta         | Crítico      |
    Cuando el sistema guarda la ficha técnica en la base de datos
    Entonces los datos estructurados quedan disponibles para consulta histórica, métricas globales y mapas de calor
