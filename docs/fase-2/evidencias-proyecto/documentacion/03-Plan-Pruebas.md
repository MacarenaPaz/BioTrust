# Plan y Matriz de Evidencias de Pruebas - BioTrust

## 1. Estrategia de Verificación
Las pruebas se ejecutaron sobre el entorno contenedorizado (`docker-compose up -d --build`) validando integridad criptográfica, controles de acceso 2FA, detección biométrica en navegador, orquestación multi-firmante y detección de manipulación documental.

## 2. Matriz de Casos de Prueba Ejecutados

| ID | Módulo | Caso de Prueba | Datos / Acción de Entrada | Resultado Esperado | Estado |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **CP-01** | Paso 1: Identificación | Validación de campos obligatorios y formato de correo | Ingreso de R.U.T. inválido o correo sin `@` en firmante o co-firmante. | El sistema bloquea el avance al Paso 2 y muestra alerta descriptiva del campo erróneo. | **APROBADO** |
| **CP-02** | Paso 1: Multi-Firmante | Configuración de flujo Secuencial vs. Paralelo | Agregar 2 co-firmantes con R.U.T., Nombre, Correo y Rol; alternar modalidad. | En Secuencial se asignan turnos ordenados (`Turno 1`, `Turno 2`); en Paralelo quedan habilitados simultáneamente. | **APROBADO** |
| **CP-03** | Paso 2: Seguridad 2FA | Validación de código OTP incorrecto y correcto | Ingresar PIN erróneo `000000` y luego el PIN dinámico válido. | Rechaza el código erróneo manteniendo el bloqueo; desbloquea la cámara al ingresar el código válido. | **APROBADO** |
| **CP-04** | Paso 2: Biometría | Detección anti-obstrucción facial | Cubrir parcialmente el rostro con la mano frente a la cámara. | MediaPipe Hands/Face detecta obstrucción, pausa el desafío y solicita despejar el rostro. | **APROBADO** |
| **CP-05** | Paso 2: Biometría | Ejecución de Prueba de Vida Activa (*Liveness*) | Realizar sonrisa sostenida y doble parpadeo frente a la webcam. | Ambos indicadores cambian a estado completado y habilitan el avance al Paso 3. | **APROBADO** |
| **CP-06** | Paso 4: Entregables | Generación de PDF Firmado y Certificado de Auditoría | Aceptar consentimiento en Paso 3 y descargar ambos documentos en Paso 4. | Se descargan dos PDF válidos: el documento con sello/QR y el Certificado con la tabla completa de firmantes. | **APROBADO** |
| **CP-07** | Verificador Público | Detección de documento adulterado (*Tampering*) | Modificar 1 carácter en un PDF firmado y subirlo al Verificador Público. | El hash recalculado difiere del original y el sistema emite alerta roja de **Documento Alterado / Inválido**. | **APROBADO** |
| **CP-08** | Integraciones | Emisión de eventos Webhook en tiempo real | Completar el flujo de firma de principio a fin y revisar la consola Webhook. | Se registran los 6 eventos JSON con timestamp, folio único y estado HTTP `200 OK`. | **APROBADO** |
