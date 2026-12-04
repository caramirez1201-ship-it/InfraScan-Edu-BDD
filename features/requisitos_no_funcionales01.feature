Característica: Requisitos no funcionales y atributos de calidad de InfraScan Edu (HU51 - HU54)
  Como director de institución educativa y responsable de mantenimiento
  Quiero que la plataforma sea rápida, sencilla, multiplataforma y confiable
  Para gestionar la evaluación de infraestructura sin esperas ni errores técnicos

  @HU51 @NoFuncional @Rendimiento
  Esquema del escenario: Tiempo de respuesta de la plataforma e indicador de progreso
    Dado que el director accede a la vista "<pantalla>" bajo condición de red "<estado_red>"
    Cuando el sistema consulta los datos desde la nube
    Entonces la información se visualiza en "<tiempo_carga>" segundos sin superar el límite de "<limite_segundos>" segundos
    Y muestra el indicador de progreso mientras completa la carga

    Ejemplos:
      | pantalla   | estado_red | tiempo_carga | limite_segundos |
      | Planes     | Estable    | 2.1          | 3               |
      | Ambientes  | Estable    | 2.5          | 3               |
      | Resultados | Estable    | 2.8          | 3               |
      | Historial  | Estable    | 4.2          | 5               |
      | Resultados | Lenta      | 6.5          | 10              |

  @HU52 @NoFuncional @Usabilidad
  Esquema del escenario: Interfaz sencilla para capturar y enviar fotografías sin capacitación
    Dado que el responsable de evaluación abre la sección "Fotografías" desde un celular
    Cuando realiza el flujo de captura y envío bajo condición "<escenario_uso>"
    Entonces obtiene el resultado "<resultado_esperado>" en máximo 5 pasos con botones legibles y sin tecnicismos

    Ejemplos:
      | escenario_uso             | resultado_esperado                                                    |
      | Primera vez con conexión  | Completa selección, captura y envío en 4 pasos sin pedir ayuda       |
      | Pantalla móvil pequeña    | Todos los botones táctiles son visibles sin cortes ni superposición   |
      | Envío sin conexión a red  | Muestra el aviso "No se pudo enviar. Revisa tu conexión e inténtalo de nuevo" |

  @HU53 @NoFuncional @Compatibilidad
  Esquema del escenario: Compatibilidad multidispositivo y cross-browser sin pérdida de contenido
    Dado que el responsable de mantenimiento ingresa a InfraScan Edu desde "<dispositivo_entorno>"
    Cuando navega por las pantallas de captura, "Resultados" y "Mapa de calor"
    Entonces el diseño responsivo adapta textos, tablas y botones sin cortes ni errores funcionales

    Ejemplos:
      | dispositivo_entorno |
      | Celular Android     |
      | Celular iOS         |
      | Navegador Chrome    |
      | Navegador Edge      |
      | Navegador Safari    |
      | Navegador Firefox   |

  @HU54 @NoFuncional @Confiabilidad
  Esquema del escenario: Confiabilidad de los resultados del análisis con IA y respaldo técnico
    Dado que el modelo de IA analiza fotografías de prueba evaluadas por un ingeniero civil
    Cuando la imagen procesada presenta nivel de nitidez "<calidad_imagen>"
    Entonces el sistema aplica el criterio "<comportamiento_confiabilidad>"
    Y muestra en pantalla el aviso "Resultado referencial. No reemplaza la evaluación técnica"

    Ejemplos:
      | calidad_imagen | comportamiento_confiabilidad                                       |
      | Nítida         | Alcanza una precisión igual o superior al 80% (mínimo 40 de 50 fotos) |
      | Borrosa/Oscura | Marca automáticamente el hallazgo como "Requiere revisión del ingeniero civil" |
