#language: es
Característica: Registro y configuración de instituciones y evaluaciones (EP02)
  Como director de una institución educativa
  Quiero registrar los datos de mi colegio, su ubicación y los ambientes a inspeccionar
  Para configurar el alcance de la evaluación antes de capturar fotografías

  @HU05
  Esquema del escenario: Registrar información de la institución educativa
    Dado que el director abre el formulario de registro de institución
    Cuando ingresa el nombre "<nombre_colegio>" y código modular "<codigo_modular>" y presiona "Guardar"
    Entonces el sistema responde con el resultado "<resultado>"

    Ejemplos:
      | nombre_colegio    | codigo_modular | resultado                                           |
      | Colegio San Juan  | 1234567        | Registro exitoso                                    |
      | Colegio San Juan  |                | Error: El código modular es obligatorio             |

  @HU06
  Esquema del escenario: Registrar la ubicación de la institución educativa
    Dado que el director completa el formulario de ubicación geográfica
    Cuando selecciona departamento "<dep>", provincia "<prov>", distrito "<dist>" y dirección "<dir>"
    Entonces el sistema valida los campos y muestra "<mensaje_ubicacion>"

    Ejemplos:
      | dep  | prov | dist        | dir               | mensaje_ubicacion                              |
      | Lima | Lima | Santa Anita | Av. Las Flores 123| Ubicación guardada y visible en el resumen     |
      | Lima | Lima |             | Av. Las Flores 123| Debe completar todos los campos requeridos     |

  @HU07
  Escenario: Seleccionar múltiples ambientes que serán evaluados
    Dado que el director ingresa a la pantalla de selección de ambientes
    Cuando marca las siguientes áreas del colegio:
      | tipo_ambiente | seleccionado |
      | Aula          | Sí           |
      | Laboratorio   | Sí           |
      | Baño          | Sí           |
      | Pasillo       | No           |
      | Patio         | Sí           |
    Entonces los cuatro ambientes marcados quedan incluidos en el alcance de la evaluación

  @HU08
  Esquema del escenario: Registrar nombre y tipo de cada ambiente seleccionado
    Dado que el director configura los ambientes incluidos en la evaluación
    Cuando registra el nombre "<nombre_ambiente>" y tipo "<tipo>"
    Entonces el sistema valida el registro con el resultado "<estado_guardado>"

    Ejemplos:
      | nombre_ambiente         | tipo        | estado_guardado                                  |
      | Aula 101 - Primer Grado | Aula        | Ambiente asociado a la institución               |
      | Laboratorio de Cómputo  | Laboratorio | Ambiente asociado a la institución               |
      |                         | Baño        | Error: El nombre del ambiente es obligatorio     |

  @HU09
  Esquema del escenario: Revisar y confirmar los datos de la evaluación
    Dado que el director abre la vista "Revisión final" antes de iniciar las fotos
    Cuando verifica que los datos obligatorios estén completos en estado "<integridad>" y presiona "Confirmar evaluación"
    Entonces el sistema muestra la notificación "<notificacion_confirmacion>"

    Ejemplos:
      | integridad | notificacion_confirmacion                               |
      | Completa   | Datos listos, puede iniciar el registro fotográfico     |
      | Incompleta | Complete los datos obligatorios pendientes              |
