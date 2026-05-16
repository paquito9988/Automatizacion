#!/bin/bash

CARPETA_ORIGEN="/home/master/documentacion"

CARPETA_DESTINO="/Backups"

FICHERO_DE_CONTROL="$CARPETA_DESTINO/ultimo_backup.txt"

FECHA_ACTUAL=$(date +%Y-%m-%d_%H-%M-%S)

if [ ! -f "$FICHERO_DE_CONTROL" ];then
	echo "0" > "$FICHERO_DE_CONTROL"

fi

ULTIMO_BACKUP=$(cat "$FICHERO_DE_CONTROL")

SIGUIENTE_BACKUP=$((ULTIMO_BACKUP + 1))

if [ "$SIGUIENTE_BACKUP" -gt 4 ]; then
	SIGUIENTE_BACKUP=1
fi

rm -f "$CARPETA_DESTINO/directorio$SIGUIENTE_BACKUP"/*

if tar -czf "$CARPETA_DESTINO/directorio$SIGUIENTE_BACKUP/copia$FECHA_ACTUAL.tar.gz" -C  "$CARPETA_ORIGEN" .

then
	echo "$SIGUIENTE_BACKUP" > "$FICHERO_DE_CONTROL"
	echo "Copia realizada correctamente en el directorio $SIGUIENTE_BACKUP"
else
	echo "Error: no se ha podido realizar la copia de seguridad"
fi


