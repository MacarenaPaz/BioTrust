# Manuales de Despliegue y Operación - BioTrust

---

## Parte I: Manual Técnico de Despliegue

### 1. Prerrequisitos
* **Sistema Operativo:** Windows 10/11, Linux o macOS.
* **Software:** Docker Desktop (con Docker Compose v2+) y Git.
* **Hardware:** Cámara web funcional para pruebas biométricas.

### 2. Instalación y Levantamiento de Servicios
1. Clonar el repositorio y navegar a la carpeta del sistema:
   ```bash
   git clone https://github.com/MacarenaPaz/BioTrust.git
   cd BioTrust/docs/fase-2/evidencias-proyecto/sistema

2. Construir e iniciar los contenedores en segundo plano:
   ```bash
   docker-compose up -d --build
   ```
3. Verificar que los contenedores estén en ejecución (`Up`):
   ```bash
   docker-compose ps
   ```
4. Acceder desde el navegador web (Chrome o Edge recomendado) a `http://localhost:3000`.

---

## Parte II: Manual de Usuario Final

### 1. Proceso de Firma Biométrica (4 Pasos)
* **Paso 1 — Documento y Participantes:**
  1. Sube el archivo PDF a firmar (o utiliza el documento de ejemplo precargado). Observa el cálculo automático de su huella **SHA-256**.
  2. Completa tus datos como **Firmante Principal** (R.U.T., N° de Serie de cédula, Nombre Completo y Correo).
  3. *(Opcional)* Haz clic en **+ Agregar Co-firmante**, ingresa sus 4 datos obligatorios (R.U.T., Nombre, Correo y Rol) y elige si la firma será **Secuencial** o **Paralela**.
  4. Presiona **Continuar a Verificación**.
* **Paso 2 — Doble Factor (2FA) y Biometría:**
  1. Revisa el código PIN de 6 dígitos enviado a tu correo (en modo demostración aparece en la notificación superior) e ingrésalo en el modal de seguridad.
  2. Autoriza el permiso de cámara web en el navegador.
  3. Centra tu rostro en el óvalo guía, asegúrate de no cubrir tu cara y realiza las dos acciones solicitadas en pantalla: **sonreír** y **parpadear dos veces**.
* **Paso 3 — Revisión y Consentimiento:**
  1. Verifica el resumen del documento, la regla multi-firmante aplicada y el estado de cada participante.
  2. Marca la casilla de aceptación de identidad y consentimiento biométrico, luego presiona **Estampar Firma Digital**.
* **Paso 4 — Descarga de Entregables:**
  1. Descarga el **Documento PDF Firmado** (incluye sello criptográfico, folio y código QR).
  2. Descarga el **Certificado de Auditoría**, respaldo legal con la nómina completa de firmantes y estados del flujo.

### 2. Verificación Pública de Documentos
1. Ingresa a la pestaña **Verificador Público** en la barra superior.
2. Introduce el **Folio** o **Hash SHA-256** del certificado, o arrastra directamente el archivo PDF firmado en el recuadro de carga.
3. El sistema confirmará si el documento es auténtico y conserva su integridad original.
