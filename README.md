# 🚀 Sistema Operativo Distribuido - UTN 2025

Este proyecto consiste en el desarrollo de un Sistema Operativo Distribuido en código C, diseñado para la gestión y procesamiento de archivos en un entorno multi-módulo. Permite realizar operaciones de creación, lectura, escritura y truncado de archivos de manera distribuida.

---

## 🏗️ Arquitectura del Sistema
* **Master:** Actúa como el Kernel del sistema. Es responsable de la planificación de tareas y la distribución de carga entre los nodos de cómputo disponibles.
* **Storage:** Gestiona el almacenamiento persistente. Implementa un sistema de archivos con tamaño configurable y soporte para Deduplicación de datos mediante hashing. Incluye la opción FRESH_START para inicializar o persistir el estado del sistema.
* **Worker:** Unidad encargada de la ejecución de instrucciones. Posee una **Memoria Interna** con gestión de páginas, permitiendo configurar algoritmos de reemplazo como **LRU** o **CLOCK-M**.
* **Query Control**: Cliente encargado de inyectar solicitudes al sistema, leyendo scripts de operaciones y enviándolos al Master para su procesamiento distribuido.

---

## 📋 Guía de Instalación y Ejecución

### 0. Instalación de so-commons

Librería proporcionada por la cátedra para facilitar el uso de herramientas (listas, loggers y config).
```bash
git clone https://github.com/sisoputnfrba/so-commons-library.git
cd so-commons-library
make install
```
### 1. Configuración de Rutas (Paso Crítico)
Debido a que el sistema utiliza rutas absolutas para la persistencia y lectura, debés configurar los archivos .config con tu ruta local:
*	storage.config: Definir PUNTO_MONTAJE (Ruta absoluta hacia la carpeta /filesystem).
*	worker.config: Definir PATH_SCRIPTS (Ruta absoluta hacia la carpeta /queries en cada config del worker a utilizar).

### 2. Compilación
Desde la raíz del proyecto, compilá todos los módulos utilizando el Makefile general:
``` bash
make all
```
### 3. Orden de Lanzamiento
Para un correcto funcionamiento, seguí este orden estrictamente:
 1.	Storage: ./bin/storage storage.config (Desde /storage)
2.	Master: ./bin/master master.config (Desde /master)
3.	Workers: Podés instanciar múltiples workers en terminales separadas para paralelizar el cómputo:
```Bash
./bin/worker worker1.config 1
./bin/worker worker2.config 2
./bin/worker worker3.config 3
```
### 4. Ejecución del Demo de Consistencia
El repositorio incluye un script de Stress Test que valida la integridad de los datos bajo carga.
1.	Ubicarse en: cd query_control
2.	Otorgar permisos de ejecución: chmod +x lanzarQuerys.sh
3.	Ejecutar: ./lanzarQuerys.sh

**Nota del Demo**: El script ejecutará primero 4 ráfagas de escritura (WRITE_1 a WRITE_4) de forma controlada para asegurar la persistencia, seguidas de un flujo intensivo de 100 lecturas concurrentes para validar la capacidad de respuesta del sistema distribuido.

### Agradecimientos
* A Dan Balabunek, mi profesor de cátedra que explica las cosas con una calma y serenidad que da tiempo para asimilar los contenidos y preguntar lo que no se haya entendido.
* A sus ayudantes, Yamila Soto, el muchacho alto que se reía mucho y por todo, y la jovecita de cabello rizado, que hacen que su trabajo más entretenido y llevadero.
* A los muchachos de soporte, en especial a Matías y Damián que fueron los que me ayudaron de forma presencial.
* Al resto de los ayudantes y profesores que se tomaron el trabajo de realizar alguna guía de instalación, desarrollar las commons, actualizar contenido y muchas cosas más.
