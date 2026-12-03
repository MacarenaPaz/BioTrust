# Especificación de Requisitos de Software (SRS) - BioTrust

## 1. Propósito y Alcance
Definir los requisitos funcionales y no funcionales de **BioTrust**, plataforma web destinada a la autenticación biométrica activa (*Liveness Detection*) y firma electrónica de documentos PDF con soporte multi-firmante y verificación pública.

## 2. Actores del Sistema
1. **Firmante Principal / Originador:** Usuario que carga el documento PDF, configura las reglas de firma (secuencial o paralelo), invita co-firmantes y ejecuta la primera firma biométrica.
2. **Co-firmante Invitado:** Participante registrado en la matriz multi-firmante con rol asignado que debe completar su verificación según el orden definido.
3. **Verificador Público:** Cualquier tercero externo que consulta la validez de un documento mediante su Folio, Hash SHA-256 o carga directa del archivo PDF.
4. **Sistema Externo (Consumer Webhook):** Plataforma empresarial que recibe notificaciones HTTP POST en tiempo real ante cada hito del ciclo de vida de la firma.

## 3. Requisitos Funcionales

| ID | Nombre | Descripción |
| :--- | :--- | :--- |
| **RF-01** | Carga y Hashing de PDF | El sistema debe permitir cargar archivos `.pdf`, previsualizarlos en pantalla y calcular automáticamente su huella digital **SHA-256** local. |
| **RF-02** | Validación de Firmante Principal | El sistema debe validar formato de R.U.T. chileno, N° de Serie/Documento de cédula, Nombre Completo y Correo Electrónico antes de habilitar el flujo. |
| **RF-03** | Orquestación Multi-Firmante | El originador debe poder agregar múltiples co-firmantes (R.U.T., Nombre, Correo Electrónico y Rol) y seleccionar modalidad **Secuencial** (por turnos) o **Paralela** (simultánea). |
| **RF-04** | Autenticación de Doble Factor (2FA) | Antes de iniciar la biometría, el usuario debe validar un código PIN OTP de 6 dígitos enviado a su correo registrado. |
| **RF-05** | Prueba de Vida Activa (*Liveness*) | El motor biométrico debe exigir acceso a cámara, verificar ausencia de obstrucciones (manos/objetos cubriendo el rostro) y validar dos desafíos activos en tiempo real: **sonrisa** y **doble parpadeo**. |
| **RF-06** | Estampado y Certificado de Auditoría | Al confirmar el consentimiento, el sistema debe generar: (a) el **PDF Firmado** con sello visual, folio, hash y QR; y (b) un **Certificado de Auditoría** independiente con el detalle de todos los participantes. |
| **RF-07** | Verificador Público de Integridad | El sistema debe ofrecer un módulo público capaz de validar documentos por Folio único, Hash SHA-256 o comparación bit a bit subiendo el archivo PDF. |
| **RF-08** | Consola de Webhooks | El sistema debe emitir e inspeccionar payloads JSON estructurados para los eventos `document.uploaded`, `otp.sent`, `otp.verified`, `biometrics.liveness_passed`, `document.signed` y `workflow.completed`. |

## 4. Requisitos No Funcionales

| ID | Categoría | Requisito |
| :--- | :--- | :--- |
| **RNF-01** | Seguridad | La huella digital del documento debe generarse bajo estándar criptográfico **SHA-256** resistente a colisiones. |
| **RNF-02** | Privacidad | El procesamiento de puntos faciales debe ejecutarse en el cliente sin persistir imágenes del rostro en la base de datos. |
| **RNF-03** | Usabilidad | El flujo de firma debe estructurarse en un asistente guiado de 4 pasos con retroalimentación visual inmediata en cada validación. |
| **RNF-04** | Portabilidad | Toda la solución debe desplegarse de forma reproducible mediante contenedores **Docker** y **Docker Compose**. |
| **RNF-05** | Normativa | El diseño de evidencias y trazabilidad debe alinearse con la **Ley N° 19.799** y la **Ley N° 21.663** de Chile. |
