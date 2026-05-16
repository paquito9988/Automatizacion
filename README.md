
Sistema automatizado de copias de seguridad en Linux utilizando Bash y cron.

## Características

- Copias comprimidas `.tar.gz`
- Rotación automática de 4 backups
- Automatización con cron
- Control de errores
- Restauración de backups
- Gestión de permisos Linux

## Tecnologías utilizadas

- Bash
- tar
- cron
- Ubuntu Linux

## Ejecución

```bash
chmod +x backup_semanal.sh
sudo ./backup_semanal.sh
```

# Estructura del proyecto
```
/Backups
├── directorio1
├── directorio2
├── directorio3
├── directorio4
└── ultimo_backup.txt
```

![Estructura](imagenes/Estructuracarpetas.png)

# Script utilizado
```

#!/bin/bash

CARPETA_ORIGEN="/home/master/documentacion"

CARPETA_DESTINO="/Backups"

FICHERO_DE_CONTROL="$CARPETA_DESTINO/ultimo_backup.txt"

FECHA_ACTUAL=$(date +%Y-%m-%d_%H-%M-%S)

if [ ! -f "$FICHERO_DE_CONTROL" ]; then
    echo "0" > "$FICHERO_DE_CONTROL"
fi

ULTIMO_BACKUP=$(cat "$FICHERO_DE_CONTROL")

SIGUIENTE_BACKUP=$((ULTIMO_BACKUP + 1))

if [ "$SIGUIENTE_BACKUP" -gt 4 ]; then
    SIGUIENTE_BACKUP=1
fi

rm -f "$CARPETA_DESTINO/directorio$SIGUIENTE_BACKUP"/*

if tar -czf "$CARPETA_DESTINO/directorio$SIGUIENTE_BACKUP/copia_$FECHA_ACTUAL.tar.gz" -C "$CARPETA_ORIGEN" .
then
    echo "$SIGUIENTE_BACKUP" > "$FICHERO_DE_CONTROL"
    echo "Copia realizada correctamente en el directorio $SIGUIENTE_BACKUP"
else
    echo "Error: no se ha podido realizar la copia de seguridad"
fi
```


![Ejecucion](imagenes/EjecucionScript.png)

# Funcionamiento del sistema

## 1. Obtención de fecha y hora

```
FECHA_ACTUAL=$(date +%Y-%m-%d_%H-%M-%S)
```

Se obtiene la fecha actual para generar nombres únicos en cada backup.

---

## 2. Control de rotación

```
SIGUIENTE_BACKUP=$((ULTIMO_BACKUP + 1))
```

El sistema calcula automáticamente cuál será el siguiente directorio utilizado.

Cuando el valor supera 4, vuelve automáticamente al `directorio1`.

---

## 3. Eliminación automática

```
rm -f "$CARPETA_DESTINO/directorio$SIGUIENTE_BACKUP"/*
```

Antes de generar una nueva copia, se eliminan automáticamente los backups antiguos del directorio correspondiente.

---

## 4. Compresión del backup

```
tar -czf
```

Se genera una copia comprimida en formato `.tar.gz`.

Opciones utilizadas:

- `-c` → crear archivo
- `-z` → compresión gzip
- `-f` → nombre del archivo

---

## 5. Control de errores

```
if tar ...
```

El script verifica si la copia se realizó correctamente.

En caso de error, muestra un mensaje de fallo evitando falsos mensajes de éxito.

---

# Automatización con cron

El script puede ejecutarse automáticamente mediante `cron`.

## Ejemplo de ejecución semanal

```
0 3 * * 0 /home/master/backup_semanal.sh
```

Este ejemplo ejecuta el script:

- Todos los domingos
- A las 03:00 de la madrugada

![AutomatizacionCron](imagenes/Cron1.png)

![AutomatizacionCron2](imagenes/Cron2.png)
# Pruebas realizadas

Durante el desarrollo del proyecto se realizaron diferentes pruebas:

- Comprobación de permisos Linux
- Creación automática del fichero de control
- Verificación de rotación automática
- Eliminación de backups antiguos
- Restauración de archivos comprimidos
- Automatización mediante cron

# Restauración de backups

Para descomprimir una copia de seguridad:

```
tar -xzf copia_2026-05-15.tar.gz
```

![DescompresionTar](imagenes/DescompresionTar.png)

Esto permite recuperar correctamente los archivos almacenados en el backup


![Recuperacion de Archivos](imagenes/RecuperacionArchivos.png)
# Conclusión

Con este proyecto se ha desarrollado un sistema automatizado de copias de seguridad en Linux utilizando Bash y cron.

El sistema permite crear copias comprimidas, mantener únicamente las últimas copias de seguridad y automatizar completamente el proceso.

Además, durante la realización del proyecto se han trabajado conceptos relacionados con scripting, automatización, permisos Linux y administración básica de sistemas.