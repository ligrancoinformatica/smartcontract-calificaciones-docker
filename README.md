# Smart contract de calificaciones academicas

## Autor

Hector Andres Machado Pico

Universidad Tecnica Particular de Loja - UTPL

Especializacion en Sistemas de Informacion con mencion en Blockchain y Arquitectura en la Nube.

## Descripcion

Este proyecto presenta un prototipo de contrato inteligente para verificar la integridad y trazabilidad de los registros de calificaciones academicas, tomando como referencia el contexto de la Unidad Educativa Fiscal Provincia de Cotopaxi.

El contrato permite registrar, consultar y actualizar huellas SHA-256, controlar versiones y restringir las modificaciones a una cuenta autorizada.

## Tecnologias utilizadas

- Solidity 0.8.28
- Hardhat 2.26.3
- Ethers 6.13.5
- Node.js 22
- Docker
- GitHub Codespaces

## Estructura del proyecto

- contracts/: contrato inteligente en Solidity.
- test/: pruebas automaticas del contrato.
- evidencias/: resultados de ejecucion.
- Dockerfile: configuracion del contenedor.
- package.json: dependencias y comandos.
- package-lock.json: versiones de dependencias.
- hardhat.config.js: configuracion de Hardhat.

## Construccion de la imagen

Clonar el repositorio:

```bash
git clone https://github.com/ligrancoinformatica/smartcontract-calificaciones-docker.git
cd smartcontract-calificaciones-docker
```

Construir la imagen:

```bash
docker build -t smartcontract-calificaciones:1.0.0 .
```

## Ejecucion del contenedor

```bash
docker run --rm smartcontract-calificaciones:1.0.0
```

El contenedor ejecuta las pruebas sobre la red local de Hardhat.

## Imagen publicada en Docker Hub

Repositorio publico:
https://hub.docker.com/r/ligranco/smartcontract-calificaciones

Version: 1.0.0

### Descarga de la imagen

```bash
docker pull ligranco/smartcontract-calificaciones:1.0.0
```

### Ejecucion directa

```bash
docker run --rm ligranco/smartcontract-calificaciones:1.0.0
```

No se requiere una cuenta de Docker Hub para descargar
y ejecutar esta imagen publica.

## Verificacion de la imagen publicada

Se verifico el acceso a la imagen mediante una
configuracion temporal de Docker sin credenciales guardadas.

Resultados obtenidos:

- Pruebas aprobadas: 6 de 6.
- Pruebas fallidas: 0.
- Tiempo de ejecucion: 845 ms.
- Codigo de salida: 0.

La evidencia se encuentra en:
[evidencias/verificacion-dockerhub.txt](evidencias/verificacion-dockerhub.txt)

## Resultados obtenidos

Se superaron seis pruebas automaticas:

1. Registro correcto de SHA-256.
2. Verificacion de integridad.
3. Actualizacion y control de versiones.
4. Rechazo de registros duplicados.
5. Rechazo de usuarios no autorizados.
6. Rechazo de huellas vacias.

La ejecucion inicial satisfactoria registro seis pruebas aprobadas en 804 ms y un codigo de salida igual a cero.

## Alcance y seguridad

El proyecto utiliza datos ficticios y una red blockchain local de pruebas. No contiene credenciales reales ni informacion personal de estudiantes.

El contrato constituye un prototipo academico y no reemplaza el sistema institucional de calificaciones ni la arquitectura propuesta con Hyperledger Fabric.

Para un entorno real se requieren controles adicionales de privacidad, autorizacion por roles y auditoria de seguridad.

## Reproduccion de la publicacion

Con una cuenta autorizada en Docker Hub:

```bash
docker login
docker tag smartcontract-calificaciones:1.0.0 ligranco/smartcontract-calificaciones:1.0.0
docker push ligranco/smartcontract-calificaciones:1.0.0
```
