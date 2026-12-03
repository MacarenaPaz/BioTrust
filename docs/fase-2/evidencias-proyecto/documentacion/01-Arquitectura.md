# Arquitectura del Sistema - BioTrust

## 1. Visión General
**BioTrust** implementa una arquitectura cliente-servidor contenedorizada con procesamiento criptográfico y biométrico en el borde (*Edge Computing* en navegador). Este diseño garantiza que el análisis facial y el cálculo de integridad documental ocurran localmente en el dispositivo del usuario, minimizando la exposición de datos biométricos sensibles y asegurando cumplimiento normativo.

## 2. Diagrama Lógico de Componentes

```text
+-----------------------------------------------------------------------+
|                        CLIENTE WEB (Frontend)                         |
|                       React + Vite (Puerto 3000)                      |
|                                                                       |
|  +-----------------------+  +-------------------+  +---------------+  |
|  | Motor Biométrico      |  | Módulo Cripto     |  | Generador PDF |  |
|  | MediaPipe Face Mesh   |  | Web Crypto API    |  | pdf-lib &     |  |
|  | & Hands (Liveness)    |  | (Hash SHA-256)    |  | jsPDF (QR)    |  |
|  +-----------------------+  +-------------------+  +---------------+  |
+-----------------------------------+-----------------------------------+
                                    | REST / JSON / Webhooks HTTP POST
                                    v
+-----------------------------------------------------------------------+
|                      SERVIDOR APLICACIÓN (Backend)                    |
|                         Python API (main.py)                          |
|                                                                       |
|  - Gestión de sesiones y estados de flujo multi-firmante              |
|  - Emisión y validación de códigos OTP (2FA)                          |
|  - Registro de auditoría y despacho de eventos Webhook                |
+-----------------------------------+-----------------------------------+
                                    | SQL / TCP
                                    v
+-----------------------------------------------------------------------+
|                       PERSISTENCIA (Base de Datos)                    |
|                         Motor SQL (init.sql)                          |
|                                                                       |
|  - Tablas: documentos, firmantes, folios_auditoria, logs_webhooks     |
+-----------------------------------------------------------------------+

```

## 3. Estructura de Contenedores (Docker)
El despliegue se orquesta mediante `docker-compose.yml` bajo tres servicios aislados:

| Servicio / Carpeta | Tecnología | Responsabilidad Principal |
| :--- | :--- | :--- |
| `aplicacion/frontend` | React, Vite, MediaPipe, `pdf-lib`, `jsPDF` | Interfaz de usuario en 4 pasos, captura biométrica en tiempo real, cálculo SHA-256, estampado PDF y verificador público. |
| `aplicacion/backend` | Python (`main.py`), Dockerfile | Lógica de negocio, control de flujos secuenciales/paralelos, generación de folios únicos y API de integración. |
| `base-de-datos` | SQL (`init.sql`) | Esquema relacional para trazabilidad de transacciones, estados de co-firmantes y validación pública de folios. |

## 4. Seguridad, Criptografía y Marco Normativo
* **Integridad Documental (SHA-256):** Antes y después de estampar la firma, la Web Crypto API calcula un resumen criptográfico de 256 bits. Cualquier alteración de 1 bit en el archivo invalida el hash en el Verificador Público.
* **Privacidad Biométrica (ISO/IEC 19794):** La detección de malla facial (468 puntos) y manos se ejecuta en memoria del navegador mediante WebAssembly/WebGL; no se almacenan fotografías ni videos biométricos crudos en servidores externos.
* **Cumplimiento Legal:**
  * **Ley N° 19.799 (Chile):** Garantiza autenticidad, integridad y no repudio mediante vinculación de identidad, timestamp y certificado de auditoría.
  * **Ley N° 21.663 (Ley Marco de Ciberseguridad):** Incorpora trazabilidad completa mediante eventos Webhook auditable y gestión de incidentes de integridad.
