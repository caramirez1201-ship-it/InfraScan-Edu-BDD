#language: es
Característica: Gestión de suscripciones y planes de servicio (EP01)
  Como director de una institución educativa en InfraScan Edu
  Quiero visualizar, seleccionar, pagar y consultar el estado de mi suscripción
  Para acceder de forma continua a los servicios de evaluación de infraestructura

  @HU01
  Esquema del escenario: Visualizar planes de suscripción disponibles
    Dado que el director ingresa a la sección "Planes" de la plataforma
    Cuando la pantalla termina de cargar la oferta comercial
    Entonces visualiza la tarjeta del plan "<nombre_plan>" con precio "<precio>" y alcance "<alcance>"

    Ejemplos:
      | nombre_plan | precio   | alcance                                                 |
      | Básico      | S/ 120   | Evaluación con IA y reportes PDF estándar               |
      | Premium     | S/ 250   | Evaluación con IA, mapas de calor y validación civil    |

  @HU02
  Esquema del escenario: Seleccionar y confirmar plan de suscripción
    Dado que el director visualiza los planes disponibles en pantalla
    Cuando selecciona el plan "<plan_elegido>" y avanza al resumen de contratación
    Entonces el sistema muestra el detalle del plan y solicita confirmación antes de procesar el pago

    Ejemplos:
      | plan_elegido | accion_previa          | estado_resumen                         |
      | Básico       | Confirmar selección    | Resumen: Plan Básico listo para pago   |
      | Premium      | Modificar selección    | Resumen actualizado a Plan Premium     |

  @HU03
  Esquema del escenario: Realizar el pago de la suscripción
    Dado que el director confirmó el plan seleccionado y abrió la pasarela de pago
    Cuando ingresa los datos de pago con resultado bancario "<respuesta_banco>"
    Entonces el sistema muestra el mensaje "<mensaje_pantalla>"

    Ejemplos:
      | respuesta_banco | mensaje_pantalla                                       |
      | Aprobado        | Pago exitoso. Suscripción activada                     |
      | Rechazado       | Fondos insuficientes. Por favor presione Reintentar    |

  @HU04
  Esquema del escenario: Consultar el estado y vigencia de mi suscripción
    Dado que el director accede a la vista "Mi suscripción"
    Cuando el sistema consulta la vigencia del contrato
    Entonces muestra el estado "<estado>" con fecha de vencimiento "<vencimiento>" y aviso "<alerta>"

    Ejemplos:
      | estado            | vencimiento | alerta                                      |
      | Activa            | 15/10/2027  | Sin alertas pendientes                      |
      | Próxima a vencer  | En 5 días   | Su suscripción vencerá pronto               |
      | Vencida           | 01/10/2026  | Suscripción vencida. Habilitado botón Renovar |
