Característica: Validación técnica y colaboración con ingeniería civil (EP05)
  Como usuario de la institución e ingeniero civil
  Quiero derivar resultados, revisar daños, registrar observaciones, chatear y dar seguimiento
  Para contar con respaldo técnico especializado en el diagnóstico de infraestructura

  @HU21
  Escenario: Envío de resultados del análisis al ingeniero civil
    Dado que el análisis automatizado de IA ha concluido para el colegio
    Cuando el usuario presiona "Derivar resultados al ingeniero" y confirma el envío
    Entonces el ingeniero civil recibe una notificación push "Nueva evaluación asignada"
    Y el estado de la evaluación cambia de "Procesado" a "Pendiente de revisión"

  @HU22
  Escenario: Visualización de daños detectados por IA en el panel del ingeniero
    Dado que el ingeniero civil abre una evaluación asignada en su bandeja
    Cuando selecciona una imagen de la grilla y aplica zoom sobre la zona delimitada
    Entonces visualiza los recuadros coloreados con su severidad sin pérdida de resolución

  @HU23
  Escenario: Registro de observaciones técnicas por el ingeniero civil
    Dado que el ingeniero civil inspecciona una fisura en muro
    Cuando redacta la observación "Falla por asentamiento diferencial" y presiona guardar
    Entonces el sistema registra el comentario con fecha y hora exacta para consulta del director

  @HU24
  Escenario: Comunicación mediante chat especializado entre usuario e ingeniero
    Dado que existe un caso derivado en estado "Pendiente de revisión":
      | remitente       | mensaje                                   | hora  |
      | Director        | Ingeniero, ¿debemos clausurar el aula?    | 18:25 |
      | Ingeniero Civil | Sí, por precaución hasta apuntalar el muro| 18:30 |
    Cuando ambos intercambian mensajes en la pestaña de chat del caso
    Entonces la conversación queda almacenada en el historial con marca de fecha y hora

  @HU25
  Escenario: Registro y recepción de recomendaciones técnicas
    Dado que el ingeniero culmina la revisión visual del colegio
    Cuando guarda la recomendación "Parchar y sellar con epóxico estructural"
    Entonces el director puede visualizarla en su panel y descargarla junto con el informe PDF

  @HU26
  Esquema del escenario: Seguimiento de casos derivados al ingeniero civil
    Dado que el usuario accede al menú "Mis casos"
    Cuando consulta el estado de avance de una evaluación derivada en etapa "<etapa>"
    Entonces visualiza la bitácora actualizada y recibe notificación ante cambio de estado

    Ejemplos:
      | etapa       | detalle_bitacora                              |
      | Asignado    | Evaluación recibida por el ingeniero asignado |
      | En Revisión | Observaciones preliminares registradas        |
      | Finalizada  | Validación técnica completada al 100%         |
