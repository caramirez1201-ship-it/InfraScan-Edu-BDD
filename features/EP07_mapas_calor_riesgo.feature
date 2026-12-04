
Característica: Generación y visualización de mapas de calor de riesgo (EP07)
  Como ingeniero civil y director de institución educativa
  Quiero generar, visualizar, consultar, filtrar y descargar mapas de calor de riesgo
  Para identificar visualmente las zonas críticas de la infraestructura escolar

  @HU36
  Esquema del escenario: Generar mapas de calor de la infraestructura
    Dado que el ingeniero civil solicita generar el mapa de calor de una evaluación
    Cuando el sistema verifica la existencia de resultados con coordenadas "<disponibilidad_datos>"
    Entonces responde con "<resultado_mapa>"

    Ejemplos:
      | disponibilidad_datos | resultado_mapa                                                       |
      | Disponibles          | Renderiza el plano con manchas de concentración y confirmación verde |
      | Sin datos GPS        | Bloquea la generación y alerta falta de datos geográficos            |

  @HU37
  Escenario: Visualizar los niveles de riesgo en el mapa de calor mediante escala de colores
    Dado que el mapa de calor del colegio se encuentra desplegado en pantalla
    Cuando el ingeniero civil consulta la leyenda y las zonas coloreadas:
      | color_mapa | nivel_riesgo_asociado |
      | Rojo       | Riesgo Crítico / Alto |
      | Amarillo   | Riesgo Medio          |
      | Verde      | Riesgo Bajo / Sin daño|
    Entonces cada mancha coincide exactamente con la severidad registrada en la base de datos

  @HU38
  Esquema del escenario: Consultar los daños identificados en cada zona del mapa
    Dado que el director interactúa con el mapa de calor del colegio
    Cuando selecciona la zona "<zona_colegio>"
    Entonces el panel lateral muestra "<detalle_zona>"

    Ejemplos:
      | zona_colegio | detalle_zona                                                |
      | Pabellón A   | Lista de grietas y humedad detectadas con su nivel de riesgo|
      | Zona Verde   | No se detectaron patologías en esta zona                    |

  @HU39
  Escenario: Filtrar los resultados del mapa de calor por nivel de riesgo
    Dado que el ingeniero civil abre "Opciones de Mapa" con los niveles Bajo, Medio y Alto activos
    Cuando desmarca "Bajo" y "Medio" dejando activo únicamente "Alto"
    Entonces el plano oculta las manchas verdes y amarillas mostrando solo las zonas rojas hasta presionar "Restablecer vista"

  @HU40
  Escenario: Descargar el mapa de calor generado
    Dado que el mapa de calor es visible en el navegador del director
    Cuando presiona el botón "Descargar imagen"
    Entonces se descarga un archivo de imagen legible que conserva los nombres de pabellones y la leyenda de colores
