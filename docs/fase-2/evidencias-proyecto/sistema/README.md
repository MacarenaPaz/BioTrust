# BioTrust - Sistema de Firma Digital y Autenticación Biométrica

Plataforma web para la autenticación de identidad mediante biometría facial activa (*Liveness Detection*) y firma electrónica de documentos PDF con validación criptográfica, orquestación multi-firmante y trazabilidad mediante webhooks.

---

## Características Principales

### 1. Flujo de Firma Biométrica en 4 Pasos
* **Paso 1 - Identificación y Orquestación Multi-Firmante:**
  * Registro y validación del firmante principal (R.U.T., N° de Serie/Documento de cédula de identidad, Nombre Completo y Correo Electrónico).
  * Gestión dinámica de co-firmantes invitados con 4 campos obligatorios (`R.U.T.`, `Nombre`, `Correo Electrónico` y `Rol`).
  * Soporte para dos modalidades de flujo:
    * **Secuencial:** Respeta orden estricto de prelación por turnos.
    * **Paralelo:** Habilita a todos los participantes para firmar simultáneamente.
  * Visor PDF integrado con cálculo local de huella digital **SHA-256** mediante Web Crypto API.
* **Paso 2 - Autenticación 2FA y Prueba de Vida Activa (Liveness):**
  * Verificación de doble factor por medio de código OTP de 6 dígitos enviado al correo electrónico.
  * Motor de visión artificial en navegador basado en **MediaPipe Face Mesh** y **MediaPipe Hands** con detección anti-obstrucción y desafíos activos en tiempo real (sonrisa y doble parpadeo).
* **Paso 3 - Confirmación y Reglas de Firma:**
  * Resumen de la operación, estado de cada participante según la modalidad elegida y aceptación explícita del consentimiento biométrico.
* **Paso 4 - Entregables Criptográficos:**
  * **Documento PDF Firmado (`pdf-lib`):** Estampa un sello digital en la última página con datos del firmante, folio único, hash SHA-256 y código QR de verificación.
  * **Certificado de Auditoría Multi-Firmante (`jsPDF`):** Comprobante independiente con el listado completo de participantes, correos, roles, estados de firma y QR de validación.

### 2. Verificador Público de Folios e Integridad
* Consulta de validez por **Folio único** o **Hash SHA-256**.
* Verificación local de archivos PDF mediante carga directa (*drag & drop*) para detectar cualquier alteración posterior a la firma.

### 3. Consola de Integraciones y Webhooks
* Emisión e inspección en tiempo real de eventos HTTP POST con payloads JSON estructurados (`document.uploaded`, `otp.sent`, `otp.verified`, `biometrics.liveness_passed`, `document.signed`, `workflow.completed`).

---

## Marco Normativo y Estándares

* **Ley N° 19.799 (Chile):** Sobre documentos electrónicos, firma electrónica y servicios de certificación.
* **Ley N° 21.663 (Chile):** Ley Marco de Ciberseguridad.
* **Estándares Técnicos:** Cifrado e integridad **SHA-256** y lineamientos biométricos **ISO/IEC 19794** e **ISO/IEC 27001**.

---

## Stack Tecnológico

* **Frontend:** React (`App.jsx`)
* **Visión Artificial & Biometría:** MediaPipe (`Face Mesh`, `Hands`, `Camera Utils`)
* **Generación y Estampado PDF:** `pdf-lib`, `jsPDF`
* **Criptografía:** Web Crypto API (`SHA-256`)
* **Contenedores:** Docker & Docker Compose

---

## Despliegue Local con Docker

1. Clona el repositorio y entra a la carpeta del proyecto:
   ```bash
   git clone <URL_DE_TU_REPOSITORIO>
   cd sistema
   ```

2. Construye y levanta los contenedores:
   ```bash
   docker-compose up -d --build
   ```

3. Abre la aplicación en tu navegador:
   ```text
   http://localhost:3000
   ```

---

## Flujo de Prueba Rápida

1. Completa los datos del firmante principal y agrega uno o más co-firmantes en el **Paso 1**.
2. Ingresa el código PIN de 6 dígitos mostrado en la notificación de demo del modal 2FA (o utiliza el código maestro `123456`).
3. Permite el acceso a la cámara web en el **Paso 2** y completa los desafíos de sonrisa y doble parpadeo.
4. Acepta los términos en el **Paso 3**, estampa la firma y descarga tanto el **PDF Firmado** como el **Certificado de Auditoría** en el **Paso 4**.
